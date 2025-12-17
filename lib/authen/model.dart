// D:/Flutter Project/login_screen/lib/authen/user.dart

class User {
  final int id;
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final String username;
  final String birthDate;
  final String image;
  final String gender;
  final String university;
  final String role;
  final Address address;

  User({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    required this.username,
    required this.birthDate,
    required this.image,
    required this.gender,
    required this.university,
    required this.role,
    required this.address,
  });

  // Factory constructor để tạo một đối tượng User từ Map (JSON)
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? 0,
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      email: json['email'] ?? 'N/A',
      phone: json['phone'] ?? 'N/A',
      username: json['username'] ?? 'N/A',
      birthDate: json['birthDate'] ?? 'N/A',
      image: json['image'] ?? '',
      gender: json['gender'] ?? 'N/A',
      university: json['university'] ?? 'N/A',
      role: json['role'] ?? 'user',
      // Tạo đối tượng Address từ nested-JSON
      address: Address.fromJson(json['address'] ?? {}),
    );
  }

  // Getter tiện ích để lấy tên đầy đủ
  String get fullName => '$firstName $lastName';

  // Getter tiện ích để lấy địa chỉ đầy đủ
  String get fullAddress {
    return [
      address.address,
      address.city,
      address.state,
      address.country,
    ].where((s) => s.isNotEmpty).join(', ');
  }
}

class Address {
  final String address;
  final String city;
  final String state;
  final String country;

  Address({
    required this.address,
    required this.city,
    required this.state,
    required this.country,
  });

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      address: json['address'] ?? '',
      city: json['city'] ?? '',
      state: json['state'] ?? '',
      country: json['country'] ?? '',
    );
  }
}