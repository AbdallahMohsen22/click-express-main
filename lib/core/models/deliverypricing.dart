class DeliveryPricing {
  DeliveryPricing({
    num? status,
    String? msg,
    List<DataPricing>? data,
  }) {
    _status = status;
    _msg = msg;
    _data = data;
  }

  DeliveryPricing.fromJson(dynamic json) {
    _status = json['status'];
    _msg = json['msg'];
    if (json['data'] != null) {
      _data = [];
      json['data'].forEach((v) {
        _data!.add(DataPricing.fromJson(v));
      });
    }
  }
  num? _status;
  String? _msg;
  List<DataPricing>? _data;
  DeliveryPricing copyWith({
    num? status,
    String? msg,
    List<DataPricing>? data,
  }) =>
      DeliveryPricing(
        status: status ?? _status,
        msg: msg ?? _msg,
        data: data ?? _data,
      );
  num? get status => _status;
  String? get msg => _msg;
  List<DataPricing>? get data => _data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = _status;
    map['msg'] = _msg;
    if (_data != null) {
      map['data'] = _data!.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class DataPricing {
  DataPricing({
    num? id,
    String? description,
    String? price,
    dynamic note,
    dynamic createdAt,
    String? updatedAt,
  }) {
    _id = id;
    _description = description;
    _price = price;
    _note = note;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
  }

  DataPricing.fromJson(dynamic json) {
    _id = json['id'];
    _description = json['description'];
    _price = json['price'];
    _note = json['note'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
  }
  num? _id;
  String? _description;
  String? _price;
  dynamic _note;
  dynamic _createdAt;
  String? _updatedAt;
  DataPricing copyWith({
    num? id,
    String? description,
    String? price,
    dynamic note,
    dynamic createdAt,
    String? updatedAt,
  }) =>
      DataPricing(
        id: id ?? _id,
        description: description ?? _description,
        price: price ?? _price,
        note: note ?? _note,
        createdAt: createdAt ?? _createdAt,
        updatedAt: updatedAt ?? _updatedAt,
      );
  num? get id => _id;
  String? get description => _description;
  String? get price => _price;
  dynamic get note => _note;
  dynamic get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['description'] = _description;
    map['price'] = _price;
    map['note'] = _note;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    return map;
  }
}
