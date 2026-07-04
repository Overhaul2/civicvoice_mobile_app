
class UserRegisterModel {
  final String email;
  final String password;
  final String phoneNumber;
  final String idCardNumber;

  UserRegisterModel({
    required this.email,
    required this.password,
    required this.phoneNumber,
    required this.idCardNumber,
  });

  Map<String, dynamic> toJson() => {
    "email": email,
    "password": password,
    "phoneNumber": phoneNumber,
    "idCardNumber": idCardNumber,
  };
}