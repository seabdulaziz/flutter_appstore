import 'package:hive/hive.dart';

//part 'product.g.dart'; // Only if you use build_runner; otherwise remove this

@HiveType(typeId: 0)
class Product extends HiveObject {
  @HiveField(0)
  final int id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final double price;

  @HiveField(3)
  final String category;

  @HiveField(4)
  final String image;

  @HiveField(5)
  final String description;

  @HiveField(6)
  final double rating;

  @HiveField(7)
  final int ratingCount; // Number of reviews

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.category,
    required this.image,
    required this.description,
    required this.rating,
    required this.ratingCount,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    final ratingObj = json['rating'] ?? {};
    return Product(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      price: (json['price'] != null)
          ? (json['price'] is int
          ? (json['price'] as int).toDouble()
          : (json['price'] as num).toDouble())
          : 0.0,
      category: json['category'] ?? '',
      image: json['image'] ?? '',
      description: json['description'] ?? '',
      rating: (ratingObj['rate'] != null)
          ? (ratingObj['rate'] as num).toDouble()
          : 0.0,
      ratingCount: (ratingObj['count'] != null) ? ratingObj['count'] as int : 0,
    );
  }
}

class ProductAdapter extends TypeAdapter<Product> {
  @override
  final typeId = 0;

  @override
  Product read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{};
    for (var i = 0; i < numOfFields; i++) {
      fields[reader.readByte()] = reader.read();
    }
    return Product(
      id: fields[0] as int,
      title: fields[1] as String,
      price: fields[2] as double,
      category: fields[3] as String,
      image: fields[4] as String,
      description: fields[5] as String,
      rating: fields[6] as double,
      ratingCount: fields[7] as int,
    );
  }

  @override
  void write(BinaryWriter writer, Product obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.price)
      ..writeByte(3)
      ..write(obj.category)
      ..writeByte(4)
      ..write(obj.image)
      ..writeByte(5)
      ..write(obj.description)
      ..writeByte(6)
      ..write(obj.rating)
      ..writeByte(7)
      ..write(obj.ratingCount);
  }
}
