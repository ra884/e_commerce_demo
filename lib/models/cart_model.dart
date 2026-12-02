class CartItemModel {
  final int id;
  final int productId;
  final int quantity;
  final String productName;
  final String description;
  final String image;
  final num price;

  new({
    required this.id,
    required this.productId,
    required this.quantity,
    required this.productName,
    required this.description,
    required this.image,
    required this.price,
  });
}

class CartItemsModel {
  final List<CartItemModel> CartItems;

  new({required this.CartItems});
  factory CartItemsModel.fromJson(Map<String, dynamic> json) {
    final tempList = json["data"]
        .map<CartItemModel>(
          (item) => CartItemModel(
            id: item["id"] ?? -1,
            productId: item["productId"] ?? -1,
            quantity: item["quantity"] ?? -1,
            productName: item["productName"] ?? "",
            description: item["description"] ?? "",
            image: item["image"] ?? "",
            price: item["price"],
          ),
        )
        .toList();
    return CartItemsModel(CartItems: tempList);
  }
}
