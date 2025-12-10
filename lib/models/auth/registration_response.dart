class RegistrationResponse {
  final String token;
  final String userId;
  final String email;
  final String name;
  final String? message;

  RegistrationResponse({
    required this.token,
    required this.userId,
    required this.email,
    required this.name,
    this.message,
  });

  factory RegistrationResponse.fromJson(Map<String, dynamic> json) {
    return RegistrationResponse(
      token: json['token'] as String,
      userId: json['userId'] as String,
      email: json['email'] as String,
      name: json['name'] as String,
      message: json['message'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'userId': userId,
      'email': email,
      'name': name,
      'message': message,
    };
  }
}
