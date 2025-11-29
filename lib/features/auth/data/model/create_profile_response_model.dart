class CreateProfileResponse {
  String? status;
  String? message;
  dynamic data;
  String? traceId;

  CreateProfileResponse({this.status, this.message, this.data, this.traceId});

  CreateProfileResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'];
    traceId = json['traceId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['status'] = status;
    data['message'] = message;
    data['data'] = this.data;
    data['traceId'] = traceId;
    return data;
  }
}
