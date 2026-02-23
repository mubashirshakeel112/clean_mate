class FavouritesModel {
  final String? id;
  final String? serviceId;
  final String? userId;
  final String? title;
  final String? image;
  final String? price;
  final String? duration;
  final String? createdAt;

  const FavouritesModel({
    this.id,
    this.serviceId,
    this.userId,
    this.title,
    this.image,
    this.price,
    this.duration,
    this.createdAt,
  });

  factory FavouritesModel.fromJson(Map<String, dynamic> json) {
    return FavouritesModel(
      id: json['id'],
      serviceId: json['serviceId'],
      userId: json['userId'],
      title: json['title'],
      image: json['image'],
      price: json['price'],
      duration: json['duration'],
      createdAt: json['createdAt'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'serviceId': serviceId,
      'userId': userId,
      'title': title,
      'image': image,
      'price': price,
      'duration': duration,
      'createdAt': createdAt,
    };
  }
}
