enum UserRole {
  client,
  manager,
  staff,
  driver,
}

class UserModel {
  final String id;
  final String name;
  final String phone;
  final String email;
  final UserRole role;
  final String? avatarUrl;
  final int loyaltyPoints;
  final String? restaurantId;

  const UserModel({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
    required this.role,
    this.avatarUrl,
    this.loyaltyPoints = 120,
    this.restaurantId,
  });

  UserModel copyWith({
    String? id,
    String? name,
    String? phone,
    String? email,
    UserRole? role,
    String? avatarUrl,
    int? loyaltyPoints,
    String? restaurantId,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      role: role ?? this.role,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      loyaltyPoints: loyaltyPoints ?? this.loyaltyPoints,
      restaurantId: restaurantId ?? this.restaurantId,
    );
  }
}
