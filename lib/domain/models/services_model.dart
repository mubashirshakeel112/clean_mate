class ServicesModel {
  final String? id;
  final String? title;
  final double? price;
  final String? duration;
  final String? description;
  final String? providerId;
  final String? image;
  final double? rating;
  final List<String>? includedServices;
  final List<String>? reviews;
  // final DateTime createdAt;

  const ServicesModel({
    this.id,
    this.title,
    this.price,
    this.duration,
    this.description,
    this.providerId,
    this.image,
    this.rating,
    this.includedServices,
    this.reviews,
    // required this.createdAt,
  });

  factory ServicesModel.fromJson(Map<String, dynamic> json) {
    return ServicesModel(
      id: json['id'],
      title: json['title'],
      price: json['price'] != null
          ? double.tryParse(json['price'].toString())
          : null,
      duration: json['duration']?.toString(),
      description: json['description'],
      providerId: json['providerId'],
      image: json['image'],
      rating: json['rating'] != null
          ? double.tryParse(json['rating'].toString())
          : null,
      includedServices: json['includedServices'] != null
          ? List<String>.from(json['includedServices'])
          : null,
      reviews: json['reviews'] != null
          ? List<String>.from(json['reviews'].map((e) => e.toString()))
          : null,
      // createdAt: DateTime.parse(json['createdAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'price': price,
      'duration': duration,
      'description': description,
      'providerId': providerId,
      'image': image,
      'rating': rating,
      'includedServices': includedServices,
      'reviews': reviews,
      // 'createdAt': createdAt.toIso8601String(),
    };
  }
}
