class LoginResponse {
  String? status;
  String? message;
  LoginResponseData? data;
  String? traceId;

  LoginResponse({this.status, this.message, this.data, this.traceId});

  LoginResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? LoginResponseData.fromJson(json['data']) : null;
    traceId = json['traceId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['status'] = status;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['traceId'] = traceId;
    return data;
  }
}

class LoginResponseData {
  String? partnerId;
  String? status;
  bool? newUser;

  LoginResponseData({this.partnerId, this.status, this.newUser});

  LoginResponseData.fromJson(Map<String, dynamic> json) {
    partnerId = json['partnerId'];
    status = json['status'];
    newUser = json['newUser'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['partnerId'] = partnerId;
    data['status'] = status;
    data['newUser'] = newUser;
    return data;
  }
}
