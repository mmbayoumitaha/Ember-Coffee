import '../../core/utils/format.dart';

class Product {
  const Product({
    required this.id,
    required this.name,
    required this.region,
    required this.country,
    required this.altitude,
    required this.process,
    required this.roast,
    required this.price,
    required this.weight,
    required this.notes,
    required this.description,
    required this.imageUrl,
    this.featured = false,
  });

  final String id;
  final String name;
  final String region;
  final String country;
  final int altitude;
  final String process;
  final String roast;
  final double price;
  final String weight;
  final List<String> notes;
  final String description;
  final String imageUrl;
  final bool featured;

  String get originLine =>
      '$region, $country · ${process.split(',').first.trim()} · ${Fmt.altitude(altitude)}';

  String get elevationLine =>
      '$region, $country · ${Fmt.altitude(altitude)} Elevation';

  String get tastingLine => [
        for (var i = 0; i < notes.length; i++)
          i == 0 ? notes[i] : notes[i].toLowerCase(),
      ].join(', ');

  String get priceLabel => Fmt.price(price);

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'region': region,
        'country': country,
        'altitude': altitude,
        'process': process,
        'roast': roast,
        'price': price,
        'weight': weight,
        'notes': notes,
        'description': description,
        'imageUrl': imageUrl,
        'featured': featured,
      };

  factory Product.fromMap(Map<dynamic, dynamic> m) => Product(
        id: m['id'] as String,
        name: m['name'] as String,
        region: m['region'] as String,
        country: m['country'] as String,
        altitude: (m['altitude'] as num).toInt(),
        process: m['process'] as String,
        roast: m['roast'] as String,
        price: (m['price'] as num).toDouble(),
        weight: m['weight'] as String,
        notes: List<String>.from(m['notes'] as List),
        description: m['description'] as String,
        imageUrl: m['imageUrl'] as String,
        featured: (m['featured'] as bool?) ?? false,
      );
}
