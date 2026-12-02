class ProductModel {
  final int id;
  final String name;
  final String description;
  final String image;
  final num price;

  new({
    required this.id,
    required this.name,
    required this.description,
    required this.image,
    required this.price,
  });
}

class ProductsModel {
  final List<ProductModel> products;

  new({required this.products});
  factory ProductsModel.fromJson(Map<String, dynamic> json) {
    final tempList = json["data"]
        .map<ProductModel>(
          (product) => ProductModel(
            id: product["id"],
            name: product["name"],
            description: product["description"],
            image: product["image"],
            price: product["price"],
          ),
        )
        .toList();
    return ProductsModel(products: tempList);
  }
}
