class FavoriteModels {
  const FavoriteModels({
    required this.productName,
    required this.productID,
    required this.imageurls,
    required this.productPrice,
  });

  final String productName;
  final String productID;
  final List<dynamic> imageurls;
  final int productPrice;
}
