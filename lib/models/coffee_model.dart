class Coffee {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final String category;

  Coffee({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.category,
  });
}

// Data dummy coffee (nanti bisa diganti dengan API coffee kalau ada)
class CoffeeData {
  static List<Coffee> coffeeList = [
    Coffee(
      id: '1',
      name: 'Espresso',
      description: 'Strong and bold Italian coffee',
      price: 25000,
      imageUrl: 'https://images.unsplash.com/photo-1510591509098-f4fdc6d0ff04?w=400',
      category: 'Hot Coffee',
    ),
    Coffee(
      id: '2',
      name: 'Cappuccino',
      description: 'Espresso with steamed milk foam',
      price: 30000,
      imageUrl: 'https://images.unsplash.com/photo-1572442388796-11668a67e53d?w=400',
      category: 'Hot Coffee',
    ),
    Coffee(
      id: '3',
      name: 'Latte',
      description: 'Smooth espresso with steamed milk',
      price: 32000,
      imageUrl: 'https://images.unsplash.com/photo-1561882468-9110e03e0f78?w=400',
      category: 'Hot Coffee',
    ),
    Coffee(
      id: '4',
      name: 'Americano',
      description: 'Espresso diluted with hot water',
      price: 28000,
      imageUrl: 'https://images.unsplash.com/photo-1514432324607-a09d9b4aefdd?w=400',
      category: 'Hot Coffee',
    ),
    Coffee(
      id: '5',
      name: 'Iced Coffee',
      description: 'Refreshing cold brewed coffee',
      price: 30000,
      imageUrl: 'https://images.unsplash.com/photo-1517487881594-2787fef5ebf7?w=400',
      category: 'Cold Coffee',
    ),
    Coffee(
      id: '6',
      name: 'Mocha',
      description: 'Chocolate flavored coffee drink',
      price: 35000,
      imageUrl: 'https://images.unsplash.com/photo-1578374173705-e8e7b6d1c9c3?w=400',
      category: 'Hot Coffee',
    ),
  ];
}