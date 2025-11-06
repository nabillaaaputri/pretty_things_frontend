class User {
  final String name;
  final String email;
  final String? token;

  User({required this.name, required this.email, this.token});

  factory User.fromJson(Map<String, dynamic> json) => User(
        name: json['name'] ?? '',
        email: json['email'] ?? '',
        token: json['token'],
      );

  Map<String, dynamic> toJson() => {
        'name': name,
        'email': email,
        if (token != null) 'token': token,
      };
}
