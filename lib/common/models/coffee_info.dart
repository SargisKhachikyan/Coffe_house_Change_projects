class CoffeeInfo {
  final String name;
  final String description;
  final String image;
  final int price;
  final bool isFavorite;
  final bool isAddedToCart;
  final int id;

  const CoffeeInfo({
    required this.name,
    required this.description,
    required this.image,
    required this.price,
    required this.isFavorite,
    required this.isAddedToCart,
    required this.id,
  });
  CoffeeInfo copyWith({bool? isFavorite, bool? isAddedToCart}) {
    return CoffeeInfo(
      name: name,
      description: description,
      image: image,
      price: price,
      isFavorite: isFavorite ?? this.isFavorite,
      isAddedToCart: isAddedToCart ?? this.isAddedToCart,
      id: id,
    );
  }
}
