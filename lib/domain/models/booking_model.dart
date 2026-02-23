class BookingModel {
  final String? id;
  final String? serviceId;
  final String? userId;
  final String? userName;
  final String? serviceName;
  final String? image;
  final String? date;
  final String? time;
  final String? status;
  final String? createdAt;

  const BookingModel({
    this.id,
    this.serviceId,
    this.userId,
    this.userName,
    this.serviceName,
    this.image,
    this.date,
    this.time,
    this.status,
    this.createdAt,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      id: json['id'],
      serviceId: json['serviceId'],
      userId: json['userId'],
      userName: json['userName'],
      serviceName: json['serviceName'],
      image: json['image'],
      date: json['date'],
      time: json['time'],
      status: json['status'],
      createdAt: json['createdAt'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'serviceId': serviceId,
      'userId': userId,
      'userName': userName,
      'serviceName': serviceName,
      'image': image,
      'date': date,
      'time': time,
      'status': status,
      'createdAt': createdAt,
    };
  }
}
