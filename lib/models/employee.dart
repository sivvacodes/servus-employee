class Employee {
  final String id;
  final String name;
  final String email;
  final String role;
  final String? phone;
  final String? profileImage;
  final String? token;

  Employee({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    this.phone,
    this.profileImage,
    this.token,
  });

  factory Employee.fromJson(Map<String, dynamic> json) {
    return Employee(
      id: json['id']?.toString() ?? '',
      name: json['name'] ?? json['fullName'] ?? 'Employee',
      email: json['email'] ?? '',
      role: json['role'] ?? 'technician',
      phone: json['phone'] ?? json['phoneNumber'],
      profileImage: json['profileImage'] ?? json['profileImageUrl'],
      token: json['token'] ?? json['accessToken'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'role': role,
      'phone': phone,
      'profileImage': profileImage,
      'token': token,
    };
  }
}