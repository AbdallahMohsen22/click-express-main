class TermsPolicies {
  TermsPolicies({
    num? status,
    String? msg,
    Data? data,
  }) {
    _status = status;
    _msg = msg;
    _data = data;
  }

  TermsPolicies.fromJson(dynamic json) {
    _status = json['status'];
    _msg = json['msg'];
    _data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
  num? _status;
  String? _msg;
  Data? _data;
  TermsPolicies copyWith({
    num? status,
    String? msg,
    Data? data,
  }) =>
      TermsPolicies(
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
    List<Policies>? policies,
  }) {
    _policies = policies;
  }

  Data.fromJson(dynamic json) {
    if (json['policies'] != null) {
      _policies = [];
      json['policies'].forEach((v) {
        _policies!.add(Policies.fromJson(v));
      });
    }
  }
  List<Policies>? _policies;
  Data copyWith({
    List<Policies>? policies,
  }) =>
      Data(
        policies: policies ?? _policies,
      );
  List<Policies>? get policies => _policies;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_policies != null) {
      map['policies'] = _policies!.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class Policies {
  Policies({
    String? title,
    String? content,
    String? forData,
  }) {
    _title = title;
    _content = content;
    _forData = forData;
  }

  Policies.fromJson(dynamic json) {
    _title = json['title'];
    _content = json['content'];
    _forData = json['for'];
  }
  String? _title;
  String? _content;
  String? _forData;
  Policies copyWith({
    String? title,
    String? content,
    String? forData,
  }) =>
      Policies(
        title: title ?? _title,
        content: content ?? _content,
        forData: forData ?? _forData,
      );
  String? get title => _title;
  String? get content => _content;
  String? get forData => _forData;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['title'] = _title;
    map['content'] = _content;
    map['for'] = _forData;
    return map;
  }
}
