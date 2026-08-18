class User {
  final String username;
  final String email;
  final String? phone;
  final String? address;

  const User({
    required this.username,
    required this.email,
    this.phone,
    this.address,
  });

  User copyWith({
    String? username,
    String? email,
    String? phone,
    String? address,
  }) {
    return User(
      username: username ?? this.username,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      address: address ?? this.address,
    );
  }

  Map<String, dynamic> toJson() => {
    'username': username,
    'email': email,
    'phone': phone,
    'address': address,
  };

  factory User.fromJson(Map<String, dynamic> json) => User(
    username: json['username'] ?? '',
    email: json['email'] ?? '',
    phone: json['phone'],
    address: json['address'],
  );
}
