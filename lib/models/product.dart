class Product {
  const Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.category,
    required this.icon,
    required this.color,
  });

  final int id;
  final String title;
  final String description;
  final double price;
  final String category;
  final String icon;
  final int color;

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json['id'] as int,
        title: json['title'] as String,
        description: json['description'] as String,
        price: (json['price'] as num).toDouble(),
        category: json['category'] as String,
        icon: json['icon'] as String,
        color: json['color'] as int,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'price': price,
        'category': category,
        'icon': icon,
        'color': color,
      };
}
