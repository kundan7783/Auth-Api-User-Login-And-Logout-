class AuthModel {
  final bool? status;
  final String? message;
  final Map<String, List<String>>? errors;
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? password;
  final String? number;
  final String? gender;
  final String? address;
  final String? accessToken;

  AuthModel({
    this.status,
    this.message,
    this.errors,
    this.firstName,
    this.lastName,
    this.email,
    this.password,
    this.number,
    this.gender,
    this.address,
    this.accessToken
  });

  factory AuthModel.fromJson(Map<String, dynamic> json) {
    var data=json["data"];
    return AuthModel(
      status: json["status"],
      message: json["message"],
      errors:
          json["errors"] != null
              ? Map<String, List<String>>.from(
                json["errors"].map(
                  (key, value) => MapEntry(key, List<String>.from(value)),
                ),
              )
              : null,
      firstName: data?["first_name"],
      lastName: data?["last_name"],
      email: data?["email"],
      password: data?["password"],
      number: data?["number"],
      address: data?["address"],
      gender: data?["gender"],
      accessToken: json["access_token"],
    );
  }
}
