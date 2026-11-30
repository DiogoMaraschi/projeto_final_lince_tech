import '../../../entities/product.dart';

/// Adds database fields and conversions to [Product].
class ProductModel extends Product {
  /// The date the product was removed, if removed.
  final String? deletedAt;

  /// Creates a product model.
  ProductModel({
    super.id,
    required super.name,
    required super.barcode,
    super.description,
    required super.brand,
    super.imagePath,
    required super.salePrice,
    this.deletedAt,
  });

  /// Creates a product model from a database row.
  factory ProductModel.fromMap(Map<String, dynamic> map) {
    return ProductModel(
      id: map['id'] as int?,
      name: map['name'] as String,
      barcode: map['barcode'] as String,
      description: map['description'] as String?,
      brand: map['brand'] as String,
      imagePath: map['image_path'] as String?,
      salePrice: (map['sale_price'] as num).toDouble(),
      deletedAt: map['deleted_at'] as String?,
    );
  }

  /// Converts this product model to values for the database.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'barcode': barcode,
      'description': description,
      'brand': brand,
      'image_path': imagePath,
      'sale_price': salePrice,
      'deleted_at': deletedAt,
    };
  }

  /// Creates a database model from a [Product].
  factory ProductModel.fromEntity(Product product) {
    return ProductModel(
      id: product.id,
      name: product.name,
      barcode: product.barcode,
      description: product.description,
      brand: product.brand,
      imagePath: product.imagePath,
      salePrice: product.salePrice,
    );
  }
}
