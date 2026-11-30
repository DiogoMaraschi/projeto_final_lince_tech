import 'dart:math' as math;

import 'package:flutter/cupertino.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../entities/carrier.dart';
import '../../../entities/customer/costumer.dart';
import '../../../entities/order/order.dart';
import '../../../entities/order/order_item.dart';
import '../../../entities/order/payment_type.dart';
import '../../../entities/product.dart';
import '../../../entities/profile.dart';
import '../../../entities/route_result.dart';
import '../../../modules/carrier/usecases/get_carrier_by_id_usecase.dart';
import '../../../modules/customer/usecases/get_customer_by_id_usecase.dart';
import '../../../modules/order/order_failure.dart';
import '../../../modules/order/usecases/calculate_payment_total_usecase.dart';
import '../../../modules/order/usecases/create_order_usecase.dart';
import '../../../modules/order/usecases/delete_order_usecase.dart';
import '../../../modules/order/usecases/get_installments_usecase.dart';
import '../../../modules/order/usecases/get_order_for_editing_usecase.dart';
import '../../../modules/order/usecases/update_order_usecase.dart';
import '../../../modules/profile/profile_failure.dart';
import '../../../modules/profile/usecases/get_profile_usecase.dart';
import '../../../modules/routes/usecases/get_driving_route_usecase.dart';

/// Manages the order form, prices, route, and delivery details.
class OrderDetailsController with ChangeNotifier {
  final int? _orderId;
  /// Loads a selected customer.
  final GetCustomerByIdUsecase getCustomerByIdUsecase;
  /// Loads a selected carrier.
  final GetCarrierByIdUsecase getCarrierByIdUsecase;
  /// Calculates the driving route to the customer.
  final GetDrivingRouteUsecase getDrivingRouteUsecase;
  /// Loads the shop profile.
  final GetProfileUsecase getProfileUsecase;
  /// Calculates the payment total.
  final CalculatePaymentTotalUsecase calculatePaymentTotalUsecase;
  /// Finds the allowed installment count.
  final GetInstallmentsUsecase getInstallmentsUsecase;
  /// Saves a new order.
  final CreateOrderUsecase createOrderUsecase;
  /// Loads an order and its details for editing.
  final GetOrderForEditingUsecase getOrderForEditingUsecase;
  /// Saves changes to an existing order.
  final UpdateOrderUsecase updateOrderUsecase;
  /// Removes an order.
  final DeleteOrderUsecase deleteOrderUsecase;

  /// Creates a controller with the operations used by the order form.
  OrderDetailsController({
    required this.getCustomerByIdUsecase,
    required this.getCarrierByIdUsecase,
    required this.getDrivingRouteUsecase,
    required this.getProfileUsecase,
    required this.calculatePaymentTotalUsecase,
    required this.getInstallmentsUsecase,
    required this.createOrderUsecase,
    required this.getOrderForEditingUsecase,
    required this.updateOrderUsecase,
    required this.deleteOrderUsecase,
    int? orderId,
  }) : _orderId = orderId {
    if (orderId != null) {
      print('id no controller ${orderId}');
      _inicializeForEditing(orderId);
    }
  }

  /// Controls the internal notes field.
  final generalNotesController = TextEditingController();
  /// Controls the payment notes field.
  final paymentNotesController = TextEditingController();

  Profile? _profile;
  Customer? _selectedCustomer;
  Carrier? _selectedCarrier;
  List<OrderItem> _selectedProducts = [];
  double? _deliveryValue;
  PaymentItem? _selectedPaymentItem;
  String? _createdAt;
  /// The latest failure while working with the order.
  OrderFailure? orderError;
  /// The latest failure while loading the shop profile.
  ProfileFailure? profileError;

  DateTime? _estimatedDeliveryAt;
  DateTime? _deliveredAt;

  /// The selected expected delivery date.
  DateTime? get estimatedDeliveryAt => _estimatedDeliveryAt;

  /// The date when the order was delivered, if delivered.
  DateTime? get deliveredAt => _deliveredAt;

  /// Whether the order was already delivered.
  bool get isDelivered => _deliveredAt != null;

  /// Changes the expected delivery date.
  set setEstimatedDeliveryAt(DateTime? value) {
    _estimatedDeliveryAt = value;
    notifyListeners();
  }

  /// Changes the delivery date.
  set setDeliveredAt(DateTime? value) {
    _deliveredAt = value;
    notifyListeners();
  }

  /// The calculated delivery price.
  double? get deliveryValue => _deliveryValue;

  GoogleMapController? _mapController;

  /// The customer selected for this order.
  Customer? get selectedCustomer => _selectedCustomer;

  /// The carrier selected for this order.
  Carrier? get selectedCarrier => _selectedCarrier;

  /// The shop profile used to calculate the route.
  Profile? get profile => _profile;

  RouteResult? _routeResult;

  /// The products selected for this order.
  List<OrderItem> get selectedProducts => List.unmodifiable(_selectedProducts);

  /// The route distance in meters, if available.
  int? get deliveryDistance => _routeResult?.distanceMeters;

  /// The selected payment details.
  PaymentItem? get selectedPaymentItem => _selectedPaymentItem;

  /// The total price of products before discounts.
  double get productsSubtotal =>
      _selectedProducts.fold(0.0, (sum, item) => sum + item.subtotal);

  /// The total discount applied to products.
  double get totalDiscount =>
      _selectedProducts.fold(0.0, (sum, item) => sum + item.discountAmount);

  /// The total price of products after discounts.
  double get productsTotal =>
      _selectedProducts.fold(0.0, (sum, item) => sum + item.total);

  double get _orderBaseTotal => productsTotal + (_deliveryValue ?? 0);

  bool _isLoading = false;

  /// Whether the order data is currently loading.
  bool get isLoading => _isLoading;

  /// Whether this form is editing an existing order.
  bool get isEditing => _orderId != null;

  /// Returns the maximum installments allowed for a payment type.
  int maxInstallmentsFor(PaymentType type) =>
      getInstallmentsUsecase(type, _orderBaseTotal);

  /// Returns the total for a payment type and installment count.
  double paymentTotalFor(PaymentType type, int installments) =>
      calculatePaymentTotalUsecase(
        PaymentItem(paymentType: type, installments: installments),
        _orderBaseTotal,
      );

  /// The payment fee added to the order total.
  double get additionalFee {
    final paymentItem = _selectedPaymentItem;
    if (paymentItem == null) return 0;

    return calculatePaymentTotalUsecase(paymentItem, _orderBaseTotal) -
        _orderBaseTotal;
  }

  /// The final order total including delivery and payment fee.
  double get orderTotal => _orderBaseTotal + additionalFee;

  /// The route points converted for the Google Maps widget.
  List<LatLng> get geoPoints {
    return _routeResult?.points
            .map((point) => LatLng(point.latitude, point.longitude))
            .toList() ??
        [];
  }

  /// Stores the Google Maps controller and positions the map when possible.
  void setController(GoogleMapController controller) {
    _mapController = controller;

    if (_profile != null && _selectedCustomer != null) {
      changeCameraPosition();
    }
  }

  /// Changes the selected payment details.
  void selectPaymentItem(PaymentItem paymentItem) {
    _selectedPaymentItem = paymentItem;
    notifyListeners();
  }

  /// Selects a customer and recalculates the route and delivery price.
  Future<void> selectCustomer(int id) async {
    _deliveryValue = null;

    try {
      final result = await getCustomerByIdUsecase(id);

      _selectedCustomer = result;

      await getDrivingRoute();
      await changeCameraPosition();

      if (_selectedCustomer != null && _selectedCarrier != null)
        setDeliveryValue();
    } catch (e) {
      debugPrint('Não foi possível buscar os dados $e');
    } finally {
      notifyListeners();
    }
  }

  /// Selects a carrier and recalculates the delivery price.
  Future<void> selectCarrier(int id) async {
    _deliveryValue = null;

    try {
      final result = await getCarrierByIdUsecase(id);
      _selectedCarrier = result;
      notifyListeners();

      if (_selectedCustomer != null && _selectedCarrier != null)
        setDeliveryValue();
    } catch (e) {
      debugPrint('Não foi possível buscar os dados');
    }
  }

  /// Replaces the selected products using their chosen quantities.
  void selectProducts({
    required List<Product> productsCompleteList,
    required Map<int, int> quantities,
  }) {
    _selectedProducts = productsCompleteList
        .where((p) => p.id != null && quantities.containsKey(p.id))
        .map((p) {
          final id = p.id!;
          return OrderItem(
            product: p,
            quantity: quantities[id]!,
            unitPrice: p.salePrice,
          );
        })
        .toList();

    notifyListeners();
  }

  /// Adds one unit to a selected product.
  void incrementProduct(int productId) {
    _selectedProducts = selectedProducts.map((m) {
      if (m.product.id == productId) {
        return m.copyWith(quantity: m.quantity + 1);
      }
      return m;
    }).toList();

    notifyListeners();
  }

  /// Removes one unit from a selected product when possible.
  void decrementProduct(int productId) {
    _selectedProducts = selectedProducts.map((m) {
      if (m.product.id == productId && m.quantity > 1) {
        return m.copyWith(quantity: m.quantity - 1);
      }
      return m;
    }).toList();

    notifyListeners();
  }

  /// Removes a product from the order.
  void deleteProduct(int productId) {
    _selectedProducts.removeWhere((m) => m.product.id == productId);
    notifyListeners();
  }

  /// Loads the route between the shop and selected customer.
  Future<void> getDrivingRoute() async {
    final profile = _profile;
    final customer = _selectedCustomer;

    if (profile == null || customer == null) return;

    _routeResult = null;

    try {
      _routeResult = await getDrivingRouteUsecase(
        originLatitude: profile.latitude,
        originLongitude: profile.longitude,
        destinationLatitude: customer.latitude,
        destinationLongitude: customer.longitude,
      );
    } catch (e) {
      debugPrint('Não foi possível calcular a distância: $e');
    } finally {
      notifyListeners();
    }
  }

  /// Loads the shop profile used by this order.
  Future<void> getProfile() async {
    try {
      final result = await getProfileUsecase();

      result.fold(
        (failure) {
          profileError = failure;
        },
        (data) {
          profileError = null;
          _profile = data;
        },
      );
    } on Exception catch (e) {
      debugPrint('Erro $e');
      profileError = ProfileFailure.loadFailed;
    } finally {
      notifyListeners();
    }
  }

  /// Adjusts the map camera to show the shop and customer.
  Future<void> changeCameraPosition() async {
    final origin = _profile;
    final destination = _selectedCustomer;

    if (origin == null || destination == null) return;

    final bounds = LatLngBounds(
      southwest: LatLng(
        math.min(origin.latitude, destination.latitude),
        math.min(origin.longitude, destination.longitude),
      ),
      northeast: LatLng(
        math.max(origin.latitude, destination.latitude),
        math.max(origin.longitude, destination.longitude),
      ),
    );

    await _mapController?.animateCamera(
      CameraUpdate.newLatLngBounds(bounds, 50),
    );
  }

  /// Changes the discount percentage for one selected product.
  void setItemDiscount({required int productId, required double percent}) {
    final safePercent = percent.clamp(0.0, 100.0).toDouble();

    _selectedProducts = _selectedProducts.map((item) {
      if (item.product.id != productId) return item;

      return item.copyWith(discountPercent: safePercent);
    }).toList();

    notifyListeners();
  }

  /// Returns the selected customer's address as display text.
  String getCustomerAddress() {
    final customer = _selectedCustomer;
    if (customer == null) return '';

    final street = customer.street;
    final number = customer.number;
    final city = customer.city;
    final state = customer.state;
    final zipcode = customer.zipCode;

    return '''
    ${street}, $number
    $city/$state - CEP $zipcode
    ''';
  }

  /// Calculates the delivery price using distance and carrier rules.
  void setDeliveryValue() {
    final distanceMeters = _routeResult?.distanceMeters;
    final carrier = _selectedCarrier;

    if (distanceMeters == null || carrier == null) {
      _deliveryValue = null;
    } else {
      final value = (distanceMeters / 1000) * carrier.costPerKm;

      value < carrier.minimumPrice
          ? _deliveryValue = carrier.minimumPrice
          : _deliveryValue = value;
    }
    notifyListeners();
  }

  /// Checks whether the required order selections were made.
  bool verifyEntities() {
    if (_selectedCustomer == null ||
        _selectedProducts.isEmpty ||
        _selectedCarrier == null ||
        _selectedPaymentItem == null ||
        _estimatedDeliveryAt == null) {
      return false;
    }
    return true;
  }

  /// Creates or updates the order and reports whether it succeeded.
  Future<bool> saveOrder() async {
    final carrier = _selectedCarrier;
    final customer = _selectedCustomer;
    final products = _selectedProducts;
    final selectedPaymentItem = _selectedPaymentItem;

    final freight = _deliveryValue;

    if (isDelivered) {
      orderError = OrderFailure.cannotEditDeliveredOrder;
      notifyListeners();
      return false;
    }

    if (customer?.id == null ||
        carrier?.id == null ||
        selectedPaymentItem == null ||
        estimatedDeliveryAt == null ||
        products.isEmpty) {
      orderError = OrderFailure.invalidOrder;
      notifyListeners();
      return false;
    }

    if (freight == null) {
      orderError = OrderFailure.deliveryNotCalculated;
      notifyListeners();
      return false;
    }

    final order = Order(
      id: _orderId,
      customerId: customer!.id!,
      carrierId: carrier!.id!,
      paymentItem: PaymentItem(
        paymentType: selectedPaymentItem.paymentType,
        installments: selectedPaymentItem.installments,
        additionalFee: additionalFee,
      ),
      freight: freight,
      paymentNotes: paymentNotesController.text,
      generalNotes: generalNotesController.text,
      createdAt: _createdAt ?? DateTime.now().toString(),
      items: products,
      estimatedDeliveredAt: _estimatedDeliveryAt.toString(),
    );

    try {
      final result = isEditing
          ? await updateOrderUsecase(order: order, profile: _profile)
          : await createOrderUsecase(order: order, profile: _profile);

      return result.fold<bool>(
        (failure) {
          orderError = failure;
          return false;
        },
        (_) {
          orderError = null;
          return true;
        },
      );
    } on Exception catch (e) {
      debugPrint('Erro $e');

      orderError = OrderFailure.saveFailed;
      return false;
    } finally {
      notifyListeners();
    }
  }

  void _inicializeForEditing(int orderId) async {
    _isLoading = true;
    notifyListeners();

    try {
      final resultForProfile = await getProfileUsecase();

      resultForProfile.fold(
        (failure) {
          profileError = failure;
        },
        (data) {
          profileError = null;
          _profile = data;
        },
      );

      final result = await getOrderForEditingUsecase(orderId);

      if (result == null) {
        orderError = OrderFailure.orderNotFound;
      }

      final order = result!.order;

      _selectedCustomer = result.customer;
      _selectedCarrier = result.carrier;
      _selectedProducts = order.items;
      _selectedPaymentItem = order.paymentItem;
      _deliveryValue = order.freight;
      _createdAt = order.createdAt;
      _estimatedDeliveryAt = order.estimatedDeliveredAt != null
          ? DateTime.tryParse(order.estimatedDeliveredAt!)
          : null;
      _deliveredAt = order.deliveredAt != null
          ? DateTime.tryParse(order.deliveredAt!)
          : null;

      paymentNotesController.text = order.paymentNotes ?? '';
      generalNotesController.text = order.generalNotes ?? '';

      await getDrivingRoute();
    } catch (e) {
      orderError = OrderFailure.orderNotFound;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Removes the current order and reports whether it succeeded.
  Future<bool> deleteOrder() async {
    if (_orderId == null) {
      return false;
    }

    try {
      final affectedRows = await deleteOrderUsecase(_orderId);
      return affectedRows > 0;
    } catch (e) {
      return false;
    }
  }

  @override
  void dispose() {
    generalNotesController.dispose();
    paymentNotesController.dispose();

    super.dispose();
  }
}
