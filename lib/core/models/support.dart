class Support {
  Support({
    num? status,
    String? msg,
    Data? data,
  }) {
    _status = status;
    _msg = msg;
    _data = data;
  }

  Support.fromJson(dynamic json) {
    _status = json['status'];
    _msg = json['msg'];
    _data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
  num? _status;
  String? _msg;
  Data? _data;
  Support copyWith({
    num? status,
    String? msg,
    Data? data,
  }) =>
      Support(
        status: status ?? _status,
        msg: msg ?? _msg,
        data: data ?? _data,
      );
  num? get status => _status;
  String? get msg => _msg;
  Data? get data => _data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = _status;
    map['msg'] = _msg;
    if (_data != null) {
      map['data'] = _data!.toJson();
    }
    return map;
  }
}

class Data {
  Data({
    String? aboutUsContent,
    String? driversWhatsappGroup,
    String? facebook,
    String? publicPhone,
  }) {
    _aboutUsContent = aboutUsContent;
    _driversWhatsappGroup = driversWhatsappGroup;
    _facebook = facebook;
    _publicPhone = publicPhone;
  }

  Data.fromJson(dynamic json) {
    _aboutUsContent = json['about_us_content'];
    _driversWhatsappGroup = json['drivers_whatsapp_group'];
    _facebook = json['facebook'];
    _publicPhone = json['public_phone'];
  }
  String? _aboutUsContent;
  String? _driversWhatsappGroup;
  String? _facebook;
  String? _publicPhone;
  Data copyWith({
    String? aboutUsContent,
    String? driversWhatsappGroup,
    String? facebook,
    String? publicPhone,
  }) =>
      Data(
        aboutUsContent: aboutUsContent ?? _aboutUsContent,
        driversWhatsappGroup: driversWhatsappGroup ?? _driversWhatsappGroup,
        facebook: facebook ?? _facebook,
        publicPhone: publicPhone ?? _publicPhone,
      );
  String? get aboutUsContent => _aboutUsContent;
  String? get driversWhatsappGroup => _driversWhatsappGroup;
  String? get facebook => _facebook;
  String? get publicPhone => _publicPhone;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['about_us_content'] = _aboutUsContent;
    map['drivers_whatsapp_group'] = _driversWhatsappGroup;
    map['facebook'] = _facebook;
    map['public_phone'] = _publicPhone;
    return map;
  }
}
