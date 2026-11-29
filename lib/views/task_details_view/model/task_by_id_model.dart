class TaskByIdModel {
  bool? success;
  String? message;
  Data? data;

  TaskByIdModel({this.success, this.message, this.data});

  TaskByIdModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? tId;
  String? uuid;
  String? title;
  String? content;
  String? status;
  String? createAt;
  String? updateAt;

  Data(
      {this.tId,
        this.uuid,
        this.title,
        this.content,
        this.status,
        this.createAt,
        this.updateAt});

  Data.fromJson(Map<String, dynamic> json) {
    tId = json['TId'];
    uuid = json['uuid'];
    title = json['title'];
    content = json['content'];
    status = json['status'];
    createAt = json['create_at'];
    updateAt = json['update_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['TId'] = this.tId;
    data['uuid'] = this.uuid;
    data['title'] = this.title;
    data['content'] = this.content;
    data['status'] = this.status;
    data['create_at'] = this.createAt;
    data['update_at'] = this.updateAt;
    return data;
  }
}
