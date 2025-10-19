class ProductsModels {
  final String image;
  final String name;
  final double price;
  final String description;

  ProductsModels({
    required this.image,
    required this.name,
    required this.price,
    required this.description,
  });

  static List<ProductsModels> products = [
    ProductsModels(
      image: "assets/product/product1.png",
      name: "October",
      price: 150.99,
      description: "reversible angora cardigan",
    ),
    ProductsModels(
      image: "assets/product/product2.png",
      name: "October",
      price: 1900.99,
      description: "reversible angora cardigan",
    ),
    ProductsModels(
      image: "assets/product/product3.png",
      name: "October",
      price: 12.99,
      description: "reversible angora cardigan",
    ),
    ProductsModels(
      image: "assets/product/product4.png",
      name: "October",
      price: 180.99,
      description: "reversible angora cardigan",
    ),
    ProductsModels(
      image: "assets/product/product5.png",
      name: "October",
      price: 920.99,
      description: "reversible angora cardigan",
    ),
    ProductsModels(
      image: "assets/product/product6.png",
      name: "October",
      price: 620.99,
      description: "reversible angora cardigan",
    ),
  ];
}
