import 'package:sqflite/sqflite.dart';

typedef _MockOrderData = ({
  int customer,
  int carrier,
  String payment,
  int installments,
  double freight,
  int createdDaysAgo,
  int? deliveredDaysAgo,
  int? expectedInDays,
  List<Map<String, Object?>> items,
});

class DatabaseSeed {
  DatabaseSeed._();

  static Future<void> insertInitialData(DatabaseExecutor db) async {
    await db.insert('profile', _profile);

    final customerIds = <int>[];
    for (final customer in _customers) {
      customerIds.add(await db.insert('customers', customer));
    }

    final carrierIds = <int>[];
    for (final carrier in _carriers) {
      carrierIds.add(await db.insert('carriers', carrier));
    }

    final productIds = <int>[];
    for (final product in _products) {
      productIds.add(await db.insert('products', product));
    }

    await _insertMockOrders(
      db,
      customerIds: customerIds,
      carrierIds: carrierIds,
      productIds: productIds,
    );
  }

  static Future<void> _insertMockOrders(
    DatabaseExecutor db, {
    required List<int> customerIds,
    required List<int> carrierIds,
    required List<int> productIds,
  }) async {
    final now = DateTime.now();
    final orders = <_MockOrderData>[
      (
        customer: 0,
        carrier: 0,
        payment: 'pix',
        installments: 1,
        freight: 15.0,
        createdDaysAgo: 2,
        deliveredDaysAgo: 1,
        expectedInDays: null,
        items: [
          _mockOrderItem(
            productId: productIds[0],
            quantity: 2,
            unitPrice: 119.99,
          ),
          _mockOrderItem(
            productId: productIds[1],
            quantity: 1,
            unitPrice: 99.99,
          ),
        ],
      ),
      (
        customer: 1,
        carrier: 1,
        payment: 'credit_card',
        installments: 3,
        freight: 18.0,
        createdDaysAgo: 1,
        deliveredDaysAgo: null,
        expectedInDays: 2,
        items: [
          _mockOrderItem(
            productId: productIds[2],
            quantity: 3,
            unitPrice: 89.99,
            discountPercent: 10,
          ),
          _mockOrderItem(
            productId: productIds[1],
            quantity: 5,
            unitPrice: 99.99,
          ),
        ],
      ),
      (
        customer: 2,
        carrier: 2,
        payment: 'cash',
        installments: 1,
        freight: 35.0,
        createdDaysAgo: 0,
        deliveredDaysAgo: 0,
        expectedInDays: null,
        items: [
          _mockOrderItem(
            productId: productIds[0],
            quantity: 10,
            unitPrice: 119.99,
            discountPercent: 5,
          ),
        ],
      ),
      (
        customer: 3,
        carrier: 3,
        payment: 'bank_transfer',
        installments: 1,
        freight: 22.0,
        createdDaysAgo: 3,
        deliveredDaysAgo: 2,
        expectedInDays: null,
        items: [
          _mockOrderItem(
            productId: productIds[3],
            quantity: 2,
            unitPrice: 79.99,
          ),
          _mockOrderItem(
            productId: productIds[4],
            quantity: 4,
            unitPrice: 439.99,
          ),
        ],
      ),
      (
        customer: 4,
        carrier: 4,
        payment: 'credit_card',
        installments: 6,
        freight: 27.0,
        createdDaysAgo: 2,
        deliveredDaysAgo: null,
        expectedInDays: 4,
        items: [
          _mockOrderItem(
            productId: productIds[3],
            quantity: 1,
            unitPrice: 79.99,
          ),
          _mockOrderItem(
            productId: productIds[2],
            quantity: 2,
            unitPrice: 89.99,
          ),
        ],
      ),
      (
        customer: 0,
        carrier: 2,
        payment: 'pix',
        installments: 1,
        freight: 20.0,
        createdDaysAgo: 5,
        deliveredDaysAgo: 4,
        expectedInDays: null,
        items: [
          _mockOrderItem(
            productId: productIds[4],
            quantity: 8,
            unitPrice: 439.99,
          ),
          _mockOrderItem(
            productId: productIds[1],
            quantity: 2,
            unitPrice: 99.99,
          ),
        ],
      ),
      (
        customer: 1,
        carrier: 0,
        payment: 'credit_card',
        installments: 2,
        freight: 16.0,
        createdDaysAgo: 0,
        deliveredDaysAgo: null,
        expectedInDays: 1,
        items: [
          _mockOrderItem(
            productId: productIds[0],
            quantity: 3,
            unitPrice: 119.99,
            discountPercent: 5,
          ),
          _mockOrderItem(
            productId: productIds[2],
            quantity: 1,
            unitPrice: 89.99,
          ),
        ],
      ),
      (
        customer: 2,
        carrier: 1,
        payment: 'cash',
        installments: 1,
        freight: 25.0,
        createdDaysAgo: 7,
        deliveredDaysAgo: 6,
        expectedInDays: null,
        items: [
          _mockOrderItem(
            productId: productIds[3],
            quantity: 1,
            unitPrice: 79.99,
          ),
          _mockOrderItem(
            productId: productIds[4],
            quantity: 3,
            unitPrice: 439.99,
          ),
        ],
      ),
      (
        customer: 3,
        carrier: 4,
        payment: 'credit_card',
        installments: 3,
        freight: 30.0,
        createdDaysAgo: 1,
        deliveredDaysAgo: null,
        expectedInDays: 3,
        items: [
          _mockOrderItem(
            productId: productIds[1],
            quantity: 6,
            unitPrice: 99.99,
          ),
          _mockOrderItem(
            productId: productIds[4],
            quantity: 5,
            unitPrice: 439.99,
          ),
        ],
      ),
      (
        customer: 4,
        carrier: 3,
        payment: 'pix',
        installments: 1,
        freight: 19.0,
        createdDaysAgo: 10,
        deliveredDaysAgo: 8,
        expectedInDays: null,
        items: [
          _mockOrderItem(
            productId: productIds[0],
            quantity: 4,
            unitPrice: 119.99,
          ),
          _mockOrderItem(
            productId: productIds[2],
            quantity: 3,
            unitPrice: 89.99,
          ),
        ],
      ),
    ];

    for (final order in orders) {
      final items = order.items;
      final productsTotal = items.fold<double>(
        0,
        (total, item) =>
            total +
            (item['unit_price'] as double) * (item['quantity'] as int) -
            (item['discount_amount'] as double),
      );
      final fee = order.payment == 'credit_card' && order.installments > 1
          ? (productsTotal + order.freight) * 0.04
          : 0.0;

      await _insertMockOrder(
        db,
        customerId: customerIds[order.customer],
        carrierId: carrierIds[order.carrier],
        paymentMethod: order.payment,
        installments: order.installments,
        freight: order.freight,
        additionalFee: fee,
        createdAt: now.subtract(Duration(days: order.createdDaysAgo)),
        deliveredAt: order.deliveredDaysAgo == null
            ? null
            : now.subtract(Duration(days: order.deliveredDaysAgo!)),
        estimatedDeliveryAt: order.expectedInDays == null
            ? null
            : now.add(Duration(days: order.expectedInDays!)),
        items: items,
      );
    }
  }

  static Future<void> _insertMockOrder(
    DatabaseExecutor db, {
    required int customerId,
    required int carrierId,
    required String paymentMethod,
    required int installments,
    required double freight,
    required double additionalFee,
    required DateTime createdAt,
    required DateTime? deliveredAt,
    required DateTime? estimatedDeliveryAt,
    required List<Map<String, Object?>> items,
  }) async {
    final orderId = await db.insert('orders', {
      'customer_id': customerId,
      'carrier_id': carrierId,
      'payment_method': paymentMethod,
      'installments': installments,
      'additional_fee': additionalFee,
      'freight': freight,
      'payment_notes': paymentMethod == 'credit_card'
          ? 'Pagamento fictício em $installments parcelas.'
          : 'Pagamento fictício para demonstração.',
      'general_notes': 'Pedido de demonstração.',
      'created_at': createdAt.toIso8601String(),
      'delivered_at': deliveredAt?.toIso8601String(),
      'estimated_delivery_at': estimatedDeliveryAt?.toIso8601String(),
    });

    for (final item in items) {
      await db.insert('order_items', {'order_id': orderId, ...item});
    }
  }

  static Map<String, Object?> _mockOrderItem({
    required int productId,
    required int quantity,
    required double unitPrice,
    double discountPercent = 0,
  }) {
    final discountAmount = unitPrice * quantity * discountPercent / 100;

    return {
      'product_id': productId,
      'quantity': quantity,
      'unit_price': unitPrice,
      'discount_amount': discountAmount,
      'discount_percent': discountPercent,
    };
  }

  static const Map<String, Object?> _profile = {
    'name': 'DHIJOR CONFECCOES',
    'legal_name': 'DHIJOR CONFECCOES LTDA',
    'cnpj': '21601949000117',
    'state': 'SC',
    'city': 'Gaspar',
    'zip_code': '89114200',
    'street': 'Rua Gisele Brick Maraschi',
    'number': '20',
    'neighborhood': 'Santa Teresinha',
    'complement': 'casa',
    // Coordenadas de demonstração usadas pelo mock de Gaspar.
    'latitude': -26.931,
    'longitude': -48.958,
    'image_path': null,
  };

  static const List<Map<String, Object?>> _customers = [
    {
      'name': 'Havan S.A.',
      'cnpj': '79379491000183',
      'legal_name': 'Havan S.A.',
      'phone': null,
      'email': null,
      'establishment_type': 'outro',
      'state': 'SC',
      'city': 'Brusque',
      'zip_code': '88353100',
      'street': 'Rodovia Deputado Antônio Heil',
      'number': '200',
      'latitude': -27.089965,
      'longitude': -48.898568,
    },
    {
      'name': 'Giassi & Cia. Ltda.',
      'cnpj': '83648477000105',
      'legal_name': 'Giassi & Cia. Ltda.',
      'phone': null,
      'email': null,
      'establishment_type': 'outro',
      'state': 'SC',
      'city': 'Içara',
      'zip_code': '88820000',
      'street': 'Rodovia SC 445, Km 67,3',
      'number': 'S/N',
      'latitude': -28.713,
      'longitude': -49.303,
    },
    {
      'name': 'Angeloni & Cia. Ltda.',
      'cnpj': '83646984000100',
      'legal_name': 'A. Angeloni & Cia. Ltda.',
      'phone': null,
      'email': null,
      'establishment_type': 'outro',
      'state': 'SC',
      'city': 'Criciúma',
      'zip_code': '88815900',
      'street': 'Avenida Centenário',
      'number': '7521',
      'latitude': -28.678,
      'longitude': -49.369,
    },
    {
      'name': 'Fort Atacadista - Balneário Camboriú',
      'cnpj': '09477652002210',
      'legal_name': 'SDB Comércio de Alimentos Ltda.',
      'phone': '4734060114',
      'email': null,
      'establishment_type': 'outro',
      'state': 'SC',
      'city': 'Balneário Camboriú',
      'zip_code': '88330116',
      'street': 'Avenida Marginal Leste, BR-101 Km 133',
      'number': 'S/N',
      'latitude': -27.002479,
      'longitude': -48.634307,
    },
    {
      'name': 'Centauro - Lapa',
      'cnpj': '06347409006953',
      'legal_name': 'SBF Comércio de Produtos Esportivos S.A.',
      'phone': null,
      'email': null,
      'establishment_type': 'outro',
      'state': 'SP',
      'city': 'São Paulo',
      'zip_code': '05038090',
      'street': "Rua Hugo D'Antola",
      'number': '200',
      'latitude': -23.519,
      'longitude': -46.709,
    },
  ];

  static const List<Map<String, Object?>> _carriers = [
    {
      'name': 'Correios',
      'legal_name': 'Empresa Brasileira de Correios e Telégrafos',
      'cnpj': '34028316000103',
      'phone': null,
      'email': null,
      'cost_per_km': 2.50, // Tarifa fictícia para demonstração.
      'minimum_price': 15.00, // Tarifa fictícia para demonstração.
    },
    {
      'name': 'Jadlog',
      'legal_name': 'Jadlog Logística S.A.',
      'cnpj': '04884082000135',
      'phone': null,
      'email': null,
      'cost_per_km': 3.10, // Tarifa fictícia para demonstração.
      'minimum_price': 18.00, // Tarifa fictícia para demonstração.
    },
    {
      'name': 'Jamef',
      'legal_name': 'Jamef Transportes Ltda.',
      'cnpj': '20147617002276',
      'phone': null,
      'email': null,
      'cost_per_km': 2.80, // Tarifa fictícia para demonstração.
      'minimum_price': 20.00, // Tarifa fictícia para demonstração.
    },
    {
      'name': 'Braspress',
      'legal_name': 'Braspress Transportes Urgentes Ltda.',
      'cnpj': '48740351000165',
      'phone': null,
      'email': null,
      'cost_per_km': 3.40, // Tarifa fictícia para demonstração.
      'minimum_price': 22.00, // Tarifa fictícia para demonstração.
    },
    {
      'name': 'Total Express',
      'legal_name': 'TEX Courier S.A.',
      'cnpj': '73939449000193',
      'phone': null,
      'email': null,
      'cost_per_km': 2.90, // Tarifa fictícia para demonstração.
      'minimum_price': 19.00, // Tarifa fictícia para demonstração.
    },
  ];

  static const List<Map<String, Object?>> _products = [
    {
      'name': 'Bola de Futebol Nike Academy Brasil',
      'barcode': '0198487820430',
      'description': 'Bola Nike Academy com design da Seleção Brasileira.',
      'brand': 'Nike',
      'sale_price': 119.99,
    },
    {
      'name': 'Camiseta Nike Dri-FIT UV Miller Masculina',
      'barcode': '0198488520209',
      'description': 'Camiseta masculina com tecnologia Nike Dri-FIT.',
      'brand': 'Nike',
      'sale_price': 149.99,
    },
    {
      'name': 'Camiseta Nike Dri-FIT Miler Masculina',
      'barcode': '0196608713067',
      'description': 'Camiseta masculina Nike Dri-FIT Miler.',
      'brand': 'Nike',
      'sale_price': 89.99,
    },
    {
      'name': 'Meia Nike Everyday Cushioned (3 pares)',
      'barcode': '0888407233609',
      'description':
          'Meias unissex Nike Everyday Cushioned, tamanho M, pretas.',
      'brand': 'Nike',
      'sale_price': 79.99,
    },
    {
      'name': 'Tênis Nike Air Zoom Upturn Masculino',
      'barcode': '0197862534504',
      'description': 'Tênis masculino Nike Air Zoom Upturn.',
      'brand': 'Nike',
      'sale_price': 439.99,
    },
  ];
}
