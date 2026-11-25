import 'package:sqflite/sqflite.dart';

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

    await _insertMockOrder(
      db,
      customerId: customerIds[0],
      carrierId: carrierIds[0],
      paymentMethod: 'pix',
      installments: 1,
      freight: 15.00,
      createdAt: now.subtract(const Duration(days: 2)),
      items: [
        _mockOrderItem(
          productId: productIds[0],
          quantity: 2,
          unitPrice: 89.90,
        ),
        _mockOrderItem(
          productId: productIds[1],
          quantity: 1,
          unitPrice: 59.90,
        ),
      ],
    );

    await _insertMockOrder(
      db,
      customerId: customerIds[1],
      carrierId: carrierIds[1],
      paymentMethod: 'credit_card',
      installments: 3,
      freight: 18.00,
      createdAt: now.subtract(const Duration(days: 1)),
      items: [
        _mockOrderItem(
          productId: productIds[2],
          quantity: 3,
          unitPrice: 74.50,
          discountPercent: 10,
        ),
        _mockOrderItem(
          productId: productIds[1],
          quantity: 5,
          unitPrice: 59.90,
        ),
      ],
    );

    await _insertMockOrder(
      db,
      customerId: customerIds[2],
      carrierId: carrierIds[2],
      paymentMethod: 'cash',
      installments: 1,
      freight: 35.00,
      createdAt: now,
      items: [
        _mockOrderItem(
          productId: productIds[0],
          quantity: 10,
          unitPrice: 89.90,
          discountPercent: 5,
        ),
      ],
    );
  }

  static Future<void> _insertMockOrder(
    DatabaseExecutor db, {
    required int customerId,
    required int carrierId,
    required String paymentMethod,
    required int installments,
    required double freight,
    required DateTime createdAt,
    required List<Map<String, Object?>> items,
  }) async {
    final orderId = await db.insert('orders', {
      'customer_id': customerId,
      'carrier_id': carrierId,
      'payment_method': paymentMethod,
      'installments': installments,
      'freight': freight,
      'payment_notes': 'Pedido fictício para demonstração.',
      'general_notes': 'Dados de exemplo do seed.',
      'created_at': createdAt.toIso8601String(),
    });

    for (final item in items) {
      await db.insert('order_items', {
        'order_id': orderId,
        ...item,
      });
    }
  }

  static Map<String, Object?> _mockOrderItem({
    required int productId,
    required int quantity,
    required double unitPrice,
    double discountPercent = 0,
  }) {
    final discountAmount =
        unitPrice * quantity * discountPercent / 100;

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
      'name': 'Academia Horizonte (demo)',
      'cnpj': '11111111000191',
      'legal_name': 'Academia Horizonte Demonstração LTDA',
      'phone': '00000000000',
      'email': 'academia@example.invalid',
      'establishment_type': 'academia',
      'state': 'SC',
      'city': 'Gaspar',
      'zip_code': '89110000',
      'street': 'Rua de Demonstração',
      'number': '100',
      'latitude': -26.923,
      'longitude': -48.955,
    },
    {
      'name': 'Escola Caminhos (demo)',
      'cnpj': '22222222000191',
      'legal_name': 'Escola Caminhos Demonstração LTDA',
      'phone': '00000000000',
      'email': 'escola@example.invalid',
      'establishment_type': 'escola',
      'state': 'SC',
      'city': 'Blumenau',
      'zip_code': '89010000',
      'street': 'Avenida de Demonstração',
      'number': '200',
      'latitude': -26.919,
      'longitude': -49.066,
    },
    {
      'name': 'Loja Esportiva Central (demo)',
      'cnpj': '33333333000191',
      'legal_name': 'Loja Esportiva Central Demonstração LTDA',
      'phone': '00000000000',
      'email': 'loja@example.invalid',
      'establishment_type': 'outro',
      'state': 'SC',
      'city': 'Joinville',
      'zip_code': '89201000',
      'street': 'Rua Comercial de Demonstração',
      'number': '300',
      'latitude': -26.304,
      'longitude': -48.846,
    },
  ];

  static const List<Map<String, Object?>> _carriers = [
    {
      'name': 'Rota Sul (demo)',
      'legal_name': 'Rota Sul Demonstração LTDA',
      'cnpj': '44444444000191',
      'phone': '00000000000',
      'email': 'rotasul@example.invalid',
      'cost_per_km': 2.50,
      'minimum_price': 15.00,
    },
    {
      'name': 'Entrega Vale (demo)',
      'legal_name': 'Entrega Vale Demonstração LTDA',
      'cnpj': '55555555000191',
      'phone': '00000000000',
      'email': 'entregavale@example.invalid',
      'cost_per_km': 3.10,
      'minimum_price': 18.00,
    },
    {
      'name': 'Carga Expressa (demo)',
      'legal_name': 'Carga Expressa Demonstração LTDA',
      'cnpj': '66666666000191',
      'phone': '00000000000',
      'email': 'cargaexpressa@example.invalid',
      'cost_per_km': 2.80,
      'minimum_price': 20.00,
    },
  ];

  static const List<Map<String, Object?>> _products = [
    {
      'name': 'Bola de futebol (demo)',
      'barcode': '2000000000015',
      'description': 'Produto fictício para demonstração.',
      'brand': 'Lince Demo',
      'sale_price': 89.90,
    },
    {
      'name': 'Camiseta esportiva (demo)',
      'barcode': '2000000000022',
      'description': 'Produto fictício para demonstração.',
      'brand': 'Lince Demo',
      'sale_price': 59.90,
    },
    {
      'name': 'Bola de vôlei (demo)',
      'barcode': '2000000000039',
      'description': 'Produto fictício para demonstração.',
      'brand': 'Lince Demo',
      'sale_price': 74.50,
    },
    {
      'name': 'Tênis esportivo (demo)',
      'barcode': '2000000000046',
      'description': 'Produto fictício para demonstração.',
      'brand': 'Lince Demo',
      'sale_price': 249.90,
    },
    {
      'name': 'Meia esportiva (demo)',
      'barcode': '2000000000053',
      'description': 'Produto fictício para demonstração.',
      'brand': 'Lince Demo',
      'sale_price': 29.90,
    },
    {
      'name': 'Garrafa esportiva (demo)',
      'barcode': '2000000000060',
      'description': 'Produto fictício para demonstração.',
      'brand': 'Lince Demo',
      'sale_price': 39.90,
    },
    {
      'name': 'Luvas de goleiro (demo)',
      'barcode': '2000000000077',
      'description': 'Produto fictício para demonstração.',
      'brand': 'Lince Demo',
      'sale_price': 119.90,
    },
    {
      'name': 'Chuteira esportiva (demo)',
      'barcode': '2000000000084',
      'description': 'Produto fictício para demonstração.',
      'brand': 'Lince Demo',
      'sale_price': 299.90,
    },
    {
      'name': 'Bermuda esportiva (demo)',
      'barcode': '2000000000091',
      'description': 'Produto fictício para demonstração.',
      'brand': 'Lince Demo',
      'sale_price': 69.90,
    },
    {
      'name': 'Mochila esportiva (demo)',
      'barcode': '2000000000107',
      'description': 'Produto fictício para demonstração.',
      'brand': 'Lince Demo',
      'sale_price': 159.90,
    },
    {
      'name': 'Boné esportivo (demo)',
      'barcode': '2000000000114',
      'description': 'Produto fictício para demonstração.',
      'brand': 'Lince Demo',
      'sale_price': 49.90,
    },
  ];
}
