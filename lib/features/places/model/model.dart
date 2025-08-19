class Place {
  final String id;
  final String name;
  final String address;
  final String description;
  final String imageUrl;
  final double rating;
  final double pricePerNight;
  final String phone;
  final String? email;
  final String? website;
  final int stars;

  Place({
    required this.id,
    required this.name,
    required this.address,
    required this.description,
    required this.imageUrl,
    required this.rating,
    required this.pricePerNight,
    required this.phone,
    this.email,
    this.website,
    required this.stars,
  });

  factory Place.fromFirestore(Map<String, dynamic> json, String id) {
    return Place(
      id: json['id'] ?? id,
      name: json['name'] ?? '',
      address: json['address'] ?? '',
      description: json['description'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      pricePerNight: (json['pricePerNight'] as num?)?.toDouble() ?? 0.0,
      phone: json['phone'] ?? '',
      email: json['email'],
      website: json['website'],
      stars: (json['stars'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'id': id,
      'name': name,
      'address': address,
      'description': description,
      'imageUrl': imageUrl,
      'rating': rating,
      'pricePerNight': pricePerNight,
      'phone': phone,
      'email': email,
      'website': website,
      'stars': stars,
    };
  }
}
