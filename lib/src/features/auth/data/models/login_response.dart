// ignore_for_file: public_member_api_docs, sort_constructors_first

class LoginResponse {
  final String? token;

  LoginResponse({this.token});

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'token': token,
    };
  }

  factory LoginResponse.fromMap(Map<String, dynamic> map) {
    return LoginResponse(
      token: map['token'] != null ? map['token'] as String : null,
    );
  }
}
