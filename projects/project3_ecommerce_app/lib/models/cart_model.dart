class CartModel {
  final String productName;
  final int productPrice;
  final String categoryName;
  final List imageUrl;
  int quantity;
  final int instock;
  final String productID;
  final String productSize;
  final int discount;
  final String description;
  final String vendorID;

  CartModel({
    required this.productName,
    required this.productPrice,
    required this.categoryName,
    required this.imageUrl,
    required this.quantity,
    required this.instock,
    required this.productID,
    required this.productSize,
    required this.discount,
    required this.description,
    required this.vendorID,
  });
}
