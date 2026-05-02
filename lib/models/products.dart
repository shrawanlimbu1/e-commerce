class ProductList {
  final String name;
  final String price;
  final String imageUrl;

  final String oldPrice;
  final String? date;

  ProductList({
    required this.name,
    required this.price,
    required this.imageUrl,

    required this.oldPrice,
    this.date,
  });
}
