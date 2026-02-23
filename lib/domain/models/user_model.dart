class UserModel {
  final String? id;
  final String? fullName;
  final String? email;
  final String? phone;
  final String? houseNumber;
  final String? city;
  final String? area;
  final String? zipCode;
  final DateTime? createdAt;

  const UserModel({
    this.id,
    this.fullName,
    this.email,
    this.phone,
    this.houseNumber,
    this.city,
    this.area,
    this.zipCode,
    this.createdAt,
  });

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] ?? '',
      fullName: map['fullName'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      houseNumber: map['houseNumber'] ?? '',
      city: map['city'] ?? '',
      area: map['area'] ?? '',
      zipCode: map['zipCode'] ?? '',
      createdAt: map['createdAt'] != null
          ? DateTime.parse(map['createdAt'])
          : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'houseNumber': houseNumber,
      'city': city,
      'area': area,
      'zipCode': zipCode,
      'createdAt': createdAt?.toIso8601String(),
    };
  }
}
