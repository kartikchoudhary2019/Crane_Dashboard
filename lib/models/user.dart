class User {
  final int? id;
  final String email;
  final String password;
  final String? name;
  final DateTime createdAt;

  User({
    this.id,
    required this.email,
    required this.password,
    this.name,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'email': email,
      'password': password,
      'name': name,
      'created_at': createdAt.toIso8601String(),
    };
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'] as int?,
      email: map['email'] as String,
      password: map['password'] as String,
      name: map['name'] as String?,
      createdAt: DateTime.parse(map['created_at'] as String),
    );
  }
}
