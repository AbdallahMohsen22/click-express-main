class NotificationModel {
  num? status;
  String? msg;
  Map<String, List<NotificationItem>>? data;

  NotificationModel({this.status, this.msg, this.data});

  NotificationModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    msg = json['msg'];

    if (json['data'] != null && json['data'] is Map<String, dynamic>) {
      data = {};
      json['data'].forEach((key, value) {
        if (value is List) {
          data![key] = value.map((e) => NotificationItem.fromJson(e)).toList();
        }
      });
    }
  }
}

class NotificationItem {
  num? id;
  num? receiverId;
  num? senderId;
  String? type;
  String? title;
  String? body;
  NotificationData? data;
  bool? isRead;
  bool? isAdmin;
  String? createdAt;
  String? updatedAt;

  NotificationItem({
    this.id,
    this.receiverId,
    this.senderId,
    this.type,
    this.title,
    this.body,
    this.data,
    this.isRead,
    this.isAdmin,
    this.createdAt,
    this.updatedAt,
  });

  NotificationItem.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    receiverId = json['receiver_id'];
    senderId = json['sender_id'];
    type = json['type'];
    title = json['title'];
    body = json['body'];
    isAdmin = json['is_admin'];
    data = (json['data'] is Map && json['data'].containsKey('order_id'))
        ? NotificationData.fromJson(json['data'])
        : null;
    isRead = json['is_read'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }
}

class NotificationData {
  num? orderId;

  NotificationData({this.orderId});

  NotificationData.fromJson(Map<String, dynamic> json) {
    orderId = json['order_id'];
  }

  Map<String, dynamic> toJson() => {'order_id': orderId};
}
