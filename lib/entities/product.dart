/// Stores the details of a product for sale.
class Product {
  /// The product's database ID, when saved.
  final int? id;
  /// The product's name.
  final String name;
  /// The product's barcode.
  final String barcode;
  /// A description of the product, if provided.
  final String? description;
  /// The product's brand.
  final String brand;
  /// The local path to the product image, if provided.
  final String? imagePath;
  /// The price charged to the customer.
  final double salePrice;

  /// Creates a product with the given details.
  Product({
    this.id,
    required this.name,
    required this.barcode,
    this.description,
    required this.brand,
    this.imagePath,
    required this.salePrice,
  });
}
