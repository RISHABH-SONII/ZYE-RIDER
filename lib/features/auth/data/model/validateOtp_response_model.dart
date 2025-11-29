class ValidateOtpResponse {
  String? token;
  bool? newUser;

  ValidateOtpResponse({this.token, this.newUser});

  ValidateOtpResponse.fromJson(Map<String, dynamic> json) {
    token = json['token'];
    newUser = json['newUser'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['token'] = this.token;
    data['newUser'] = this.newUser;
    return data;
  }
}
