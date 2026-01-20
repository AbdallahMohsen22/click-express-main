class BalanceModel {
  BalanceModel({
    num? status,
    String? msg,
    Data? data,
  }) {
    _status = status;
    _msg = msg;
    _data = data;
  }

  BalanceModel.fromJson(dynamic json) {
    _status = json['status'];
    _msg = json['msg'];
    _data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
  num? _status;
  String? _msg;
  Data? _data;
  BalanceModel copyWith({
    num? status,
    String? msg,
    Data? data,
  }) =>
      BalanceModel(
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
    MonthlySubscription? monthlySubscription,
    PackageSubscription? packageSubscription,
    Options? options,
  }) {
    _monthlySubscription = monthlySubscription;
    _packageSubscription = packageSubscription;
    _options = options;
  }

  Data.fromJson(dynamic json) {
    _monthlySubscription = json['monthly_subscription'] != null
        ? MonthlySubscription.fromJson(json['monthly_subscription'])
        : null;
    _packageSubscription = json['package_subscription'] != null
        ? PackageSubscription.fromJson(json['package_subscription'])
        : null;
    _options =
        json['options'] != null ? Options.fromJson(json['options']) : null;
  }
  MonthlySubscription? _monthlySubscription;
  PackageSubscription? _packageSubscription;
  Options? _options;
  Data copyWith({
    MonthlySubscription? monthlySubscription,
    PackageSubscription? packageSubscription,
    Options? options,
  }) =>
      Data(
        monthlySubscription: monthlySubscription ?? _monthlySubscription,
        packageSubscription: packageSubscription ?? _packageSubscription,
        options: options ?? _options,
      );
  MonthlySubscription? get monthlySubscription => _monthlySubscription;
  PackageSubscription? get packageSubscription => _packageSubscription;
  Options? get options => _options;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_monthlySubscription != null) {
      map['monthly_subscription'] = _monthlySubscription!.toJson();
    }
    if (_packageSubscription != null) {
      map['package_subscription'] = _packageSubscription!.toJson();
    }
    if (_options != null) {
      map['options'] = _options!.toJson();
    }
    return map;
  }
}

class Options {
  Options({
    List<Monthly>? monthly,
    List<Packages>? packages,
  }) {
    _monthly = monthly;
    _packages = packages;
  }

  Options.fromJson(dynamic json) {
    if (json['monthly'] != null) {
      _monthly = [];
      json['monthly'].forEach((v) {
        _monthly!.add(Monthly.fromJson(v));
      });
    }
    if (json['packages'] != null) {
      _packages = [];
      json['packages'].forEach((v) {
        _packages!.add(Packages.fromJson(v));
      });
    }
  }
  List<Monthly>? _monthly;
  List<Packages>? _packages;
  Options copyWith({
    List<Monthly>? monthly,
    List<Packages>? packages,
  }) =>
      Options(
        monthly: monthly ?? _monthly,
        packages: packages ?? _packages,
      );
  List<Monthly>? get monthly => _monthly;
  List<Packages>? get packages => _packages;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_monthly != null) {
      map['monthly'] = _monthly!.map((v) => v.toJson()).toList();
    }
    if (_packages != null) {
      map['packages'] = _packages!.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class Packages {
  Packages({
    num? id,
    String? title,
    String? price,
    String? ridesCount,
    String? description,
  }) {
    _id = id;
    _title = title;
    _price = price;
    _ridesCount = ridesCount;
    _description = description;
  }

  Packages.fromJson(dynamic json) {
    _id = json['id'];
    _title = json['title'];
    _price = json['price'];
    _ridesCount = json['rides_count'];
    _description = json['description'];
  }
  num? _id;
  String? _title;
  String? _price;
  String? _ridesCount;
  String? _description;
  Packages copyWith({
    num? id,
    String? title,
    String? price,
    String? ridesCount,
    String? description,
  }) =>
      Packages(
        id: id ?? _id,
        title: title ?? _title,
        price: price ?? _price,
        ridesCount: ridesCount ?? _ridesCount,
        description: description ?? _description,
      );
  num? get id => _id;
  String? get title => _title;
  String? get price => _price;
  String? get ridesCount => _ridesCount;
  String? get description => _description;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['title'] = _title;
    map['price'] = _price;
    map['rides_count'] = _ridesCount;
    map['description'] = _description;
    return map;
  }
}

class Monthly {
  Monthly({
    num? id,
    String? title,
    String? price,
    String? description,
  }) {
    _id = id;
    _title = title;
    _price = price;
    _description = description;
  }

  Monthly.fromJson(dynamic json) {
    _id = json['id'];
    _title = json['title'];
    _price = json['price'];
    _description = json['description'];
  }
  num? _id;
  String? _title;
  String? _price;
  String? _description;
  Monthly copyWith({
    num? id,
    String? title,
    String? price,
    String? description,
  }) =>
      Monthly(
        id: id ?? _id,
        title: title ?? _title,
        price: price ?? _price,
        description: description ?? _description,
      );
  num? get id => _id;
  String? get title => _title;
  String? get price => _price;
  String? get description => _description;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['title'] = _title;
    map['price'] = _price;
    map['description'] = _description;
    return map;
  }
}

class PackageSubscription {
  PackageSubscription({
    String? subscriptionType,
    String? title,
    String? renewalDate,
    String? price,
    num? totalRides,
    num? remainingRides,
    String? status,
    String? note,
  }) {
    _subscriptionType = subscriptionType;
    _title = title;
    _renewalDate = renewalDate;
    _price = price;
    _totalRides = totalRides;
    _remainingRides = remainingRides;
    _status = status;
    _note = note;
  }

  PackageSubscription.fromJson(dynamic json) {
    _subscriptionType = json['subscription_type'];
    _title = json['title'];
    _renewalDate = json['renewal_date'];
    _price = json['price'];
    _totalRides = json['total_rides'];
    _remainingRides = json['remaining_rides'];
    _status = json['status'];
    _note = json['note'];
  }
  String? _subscriptionType;
  String? _title;
  String? _renewalDate;
  String? _price;
  num? _totalRides;
  num? _remainingRides;
  String? _status;
  String? _note;
  PackageSubscription copyWith({
    String? subscriptionType,
    String? title,
    String? renewalDate,
    String? price,
    num? totalRides,
    num? remainingRides,
    String? status,
    String? note,
  }) =>
      PackageSubscription(
        subscriptionType: subscriptionType ?? _subscriptionType,
        title: title ?? _title,
        renewalDate: renewalDate ?? _renewalDate,
        price: price ?? _price,
        totalRides: totalRides ?? _totalRides,
        remainingRides: remainingRides ?? _remainingRides,
        status: status ?? _status,
        note: note ?? _note,
      );
  String? get subscriptionType => _subscriptionType;
  String? get title => _title;
  String? get renewalDate => _renewalDate;
  String? get price => _price;
  num? get totalRides => _totalRides;
  num? get remainingRides => _remainingRides;
  String? get status => _status;
  String? get note => _note;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['subscription_type'] = _subscriptionType;
    map['title'] = _title;
    map['renewal_date'] = _renewalDate;
    map['price'] = _price;
    map['total_rides'] = _totalRides;
    map['remaining_rides'] = _remainingRides;
    map['status'] = _status;
    map['note'] = _note;
    return map;
  }
}

class MonthlySubscription {
  MonthlySubscription({
    String? subscriptionType,
    String? title,
    String? renewalDate,
    String? price,
    String? note,
  }) {
    _subscriptionType = subscriptionType;
    _title = title;
    _renewalDate = renewalDate;
    _price = price;
    _note = note;
  }

  MonthlySubscription.fromJson(dynamic json) {
    _subscriptionType = json['subscription_type'];
    _title = json['title'];
    _renewalDate = json['renewal_date'];
    _price = json['price'];
    _note = json['note'];
  }
  String? _subscriptionType;
  String? _title;
  String? _renewalDate;
  String? _price;
  String? _note;
  MonthlySubscription copyWith({
    String? subscriptionType,
    String? title,
    String? renewalDate,
    String? price,
    String? note,
  }) =>
      MonthlySubscription(
        subscriptionType: subscriptionType ?? _subscriptionType,
        title: title ?? _title,
        renewalDate: renewalDate ?? _renewalDate,
        price: price ?? _price,
        note: note ?? _note,
      );
  String? get subscriptionType => _subscriptionType;
  String? get title => _title;
  String? get renewalDate => _renewalDate;
  String? get price => _price;
  String? get note => _note;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['subscription_type'] = _subscriptionType;
    map['title'] = _title;
    map['renewal_date'] = _renewalDate;
    map['price'] = _price;
    map['note'] = _note;
    return map;
  }
}
