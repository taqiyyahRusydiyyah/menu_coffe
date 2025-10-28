class Coffee {
  final int id;
  final String name;
  final int price;
  final String description;
  final String image;

  Coffee({
    required this.id,
    required this.name,
    required this.price,
    required this.description,
    required this.image,
  });

  factory Coffee.fromJson(Map<String, dynamic> json) {
    return Coffee(
      id: json['id'],
      name: json['name'],
      price: json['price'],
      description: json['description'],
      image: json['image'],
    );
  }
}
