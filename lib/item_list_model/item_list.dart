class ProductList {
  final String name;
  final String imageUrl;
  final String price;

  ProductList({
    required this.name,
    required this.imageUrl,
    required this.price
});
}

List<ProductList> productList = [
  ProductList(
    name: "Apple",
    imageUrl: "assets/images/apple.jpg",
    price: "120",
  ),
  ProductList(
    name: "Mango",
    imageUrl: "assets/images/mango1.jpg",
    price: "100",
  ),
  ProductList(
    name: "Grapes",
    imageUrl: "assets/images/grapes.png",
    price: "80",
  ),
];
