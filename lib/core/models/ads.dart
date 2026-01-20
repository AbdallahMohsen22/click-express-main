class Ads {
  Ads({
    bool? status,
    List<Data>? data,
  }) {
    _status = status;
    _data = data;
  }

  Ads.fromJson(dynamic json) {
    _status = json['status'];
    if (json['data'] != null) {
      _data = [];
      json['data'].forEach((v) {
        _data!.add(Data.fromJson(v));
      });
    }
  }
  bool? _status;
  List<Data>? _data;
  Ads copyWith({
    bool? status,
    List<Data>? data,
  }) =>
      Ads(
        status: status ?? _status,
        data: data ?? _data,
      );
  bool? get status => _status;
  List<Data>? get data => _data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = _status;
    if (_data != null) {
      map['data'] = _data!.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class Data {
  Data({
    num? id,
    String? title,
    String? discount_percentage,
    String? description,
    String? imageUrl,
    String? link,
    String? position,
    bool? isActive,
    String? startAt,
    String? endAt,
  }) {
    _id = id;
    _title = title;
    _description = description;
    _discount_percentage = discount_percentage;
    _imageUrl = imageUrl;
    _link = link;
    _position = position;
    _isActive = isActive;
    _startAt = startAt;
    _endAt = endAt;
  }

  Data.fromJson(dynamic json) {
    _id = json['id'];
    _title = json['title'];
    _discount_percentage = json['discount_percentage'];
    _description = json['description'];
    _imageUrl = json['image_url'];
    _link = json['link'];
    _position = json['position'];
    _isActive = json['is_active'];
    _startAt = json['start_at'];
    _endAt = json['end_at'];
  }
  num? _id;
  String? _title;
  String? _discount_percentage;
  String? _description;
  String? _imageUrl;
  String? _link;
  String? _position;
  bool? _isActive;
  String? _startAt;
  String? _endAt;
  Data copyWith({
    num? id,
    String? title,
    String? description,
    String? discount_percentage,
    String? imageUrl,
    String? link,
    String? position,
    bool? isActive,
    String? startAt,
    String? endAt,
  }) =>
      Data(
        id: id ?? _id,
        title: title ?? _title,
        description: description ?? _description,
        discount_percentage: discount_percentage ?? _discount_percentage,
        imageUrl: imageUrl ?? _imageUrl,
        link: link ?? _link,
        position: position ?? _position,
        isActive: isActive ?? _isActive,
        startAt: startAt ?? _startAt,
        endAt: endAt ?? _endAt,
      );
  num? get id => _id;
  String? get title => _title;
  String? get discount_percentage => _discount_percentage;
  String? get description => _description;
  String? get imageUrl => _imageUrl;
  String? get link => _link;
  String? get position => _position;
  bool? get isActive => _isActive;
  String? get startAt => _startAt;
  String? get endAt => _endAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['title'] = _title;
    map['discount_percentage'] = _discount_percentage;
    map['description'] = _description;
    map['image_url'] = _imageUrl;
    map['link'] = _link;
    map['position'] = _position;
    map['is_active'] = _isActive;
    map['start_at'] = _startAt;
    map['end_at'] = _endAt;
    return map;
  }
}
