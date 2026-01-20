class DeliveryRequestsModel {
  DeliveryRequestsModel({
    num? status,
    String? msg,
    Data? data,
  }) {
    _status = status;
    _msg = msg;
    _data = data;
  }

  DeliveryRequestsModel.fromJson(dynamic json) {
    _status = json['status'];
    _msg = json['msg'];
    _data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
  num? _status;
  String? _msg;
  Data? _data;
  DeliveryRequestsModel copyWith({
    num? status,
    String? msg,
    Data? data,
  }) =>
      DeliveryRequestsModel(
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
    Stats? stats,
    OrdersModel? orders,
  }) {
    _stats = stats;
    _orders = orders;
  }

  Data.fromJson(dynamic json) {
    _stats = json['stats'] != null ? Stats.fromJson(json['stats']) : null;
    _orders = json['orders'] != null ? OrdersModel.fromJson(json['orders']) : null;
  }
  Stats? _stats;
  OrdersModel? _orders;
  Data copyWith({
    Stats? stats,
    OrdersModel? orders,
  }) =>
      Data(
        stats: stats ?? _stats,
        orders: orders ?? _orders,
      );
  Stats? get stats => _stats;
  OrdersModel? get orders => _orders;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_stats != null) {
      map['stats'] = _stats!.toJson();
    }
    if (_orders != null) {
      map['orders'] = _orders!.toJson();
    }
    return map;
  }
}

class OrdersModel {
  OrdersModel({
    List<ListData>? list,
    Meta? meta,
  }) {
    _list = list;
    _meta = meta;
  }

  OrdersModel.fromJson(dynamic json) {
    if (json['list'] != null) {
      _list = [];
      json['list'].forEach((v) {
        _list!.add(ListData.fromJson(v));
      });
    }
    _meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }
  List<ListData>? _list;
  Meta? _meta;
  OrdersModel copyWith({
    List<ListData>? list,
    Meta? meta,
  }) =>
      OrdersModel(
        list: list ?? _list,
        meta: meta ?? _meta,
      );
  List<ListData>? get list => _list;
  Meta? get meta => _meta;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_list != null) {
      map['list'] = _list!.map((v) => v.toJson()).toList();
    }
    if (_meta != null) {
      map['meta'] = _meta!.toJson();
    }
    return map;
  }
}

class Meta {
  Meta({
    num? currentPage,
    num? lastPage,
    num? perPage,
    num? total,
    dynamic nextPageUrl,
    dynamic prevPageUrl,
    num? from,
    num? to,
  }) {
    _currentPage = currentPage;
    _lastPage = lastPage;
    _perPage = perPage;
    _total = total;
    _nextPageUrl = nextPageUrl;
    _prevPageUrl = prevPageUrl;
    _from = from;
    _to = to;
  }

  Meta.fromJson(dynamic json) {
    _currentPage = json['current_page'];
    _lastPage = json['last_page'];
    _perPage = json['per_page'];
    _total = json['total'];
    _nextPageUrl = json['next_page_url'];
    _prevPageUrl = json['prev_page_url'];
    _from = json['from'];
    _to = json['to'];
  }
  num? _currentPage;
  num? _lastPage;
  num? _perPage;
  num? _total;
  dynamic _nextPageUrl;
  dynamic _prevPageUrl;
  num? _from;
  num? _to;
  Meta copyWith({
    num? currentPage,
    num? lastPage,
    num? perPage,
    num? total,
    dynamic nextPageUrl,
    dynamic prevPageUrl,
    num? from,
    num? to,
  }) =>
      Meta(
        currentPage: currentPage ?? _currentPage,
        lastPage: lastPage ?? _lastPage,
        perPage: perPage ?? _perPage,
        total: total ?? _total,
        nextPageUrl: nextPageUrl ?? _nextPageUrl,
        prevPageUrl: prevPageUrl ?? _prevPageUrl,
        from: from ?? _from,
        to: to ?? _to,
      );
  num? get currentPage => _currentPage;
  num? get lastPage => _lastPage;
  num? get perPage => _perPage;
  num? get total => _total;
  dynamic get nextPageUrl => _nextPageUrl;
  dynamic get prevPageUrl => _prevPageUrl;
  num? get from => _from;
  num? get to => _to;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['current_page'] = _currentPage;
    map['last_page'] = _lastPage;
    map['per_page'] = _perPage;
    map['total'] = _total;
    map['next_page_url'] = _nextPageUrl;
    map['prev_page_url'] = _prevPageUrl;
    map['from'] = _from;
    map['to'] = _to;
    return map;
  }
}

class ListData {
  ListData({
    num? id,
    String? pickupCity,
    String? pickupArea,
    String? package_image,
    String? notes,
    String? deliveryCity,
    String? deliveryArea,
    String? deliveryFee,
    String? price,
    String? createdAt,
    bool? canComplain,
    String? userName,
    String? userType,
    dynamic userImage,
    dynamic ratingValue,
    dynamic ratingComment,
    num? userAverageRating,
    String? vehicleType,
  }) {
    _id = id;
    _pickupCity = pickupCity;
    _package_image = package_image;
    _pickupArea = pickupArea;
    _notes = notes;
    _deliveryCity = deliveryCity;
    _deliveryArea = deliveryArea;
    _deliveryFee = deliveryFee;
    _price = price;
    _createdAt = createdAt;
    _canComplain = canComplain;
    _userName = userName;
    _userType = userType;
    _userImage = userImage;
    _ratingValue = ratingValue;
    _ratingComment = ratingComment;
    _userAverageRating = userAverageRating;
    _vehicleType = vehicleType;
  }

  ListData.fromJson(dynamic json) {
    _id = json['id'];
    _package_image = json['package_image'];
    _pickupCity = json['pickup_city'];
    _pickupArea = json['pickup_area'];
    _deliveryCity = json['delivery_city'];
    _deliveryArea = json['delivery_area'];
    _deliveryFee = json['delivery_fee'];
    _price = json['price'];
    _notes = json['notes'];
    _createdAt = json['created_at'];
    _canComplain = json['can_complain'];
    _userName = json['user_name'];
    _userType = json['user_type'];
    _userImage = json['user_image'];
    _ratingValue = json['rating_value'];
    _ratingComment = json['rating_comment'];
    _userAverageRating = json['user_average_rating'];
    _vehicleType = json['vehicle_type'];
  }
  num? _id;
  String? _pickupCity;
  String? _package_image;
  String? _notes;
  String? _pickupArea;
  String? _deliveryCity;
  String? _deliveryArea;
  String? _deliveryFee;
  String? _price;
  String? _createdAt;
  bool? _canComplain;
  String? _userName;
  String? _userType;
  dynamic _userImage;
  dynamic _ratingValue;
  dynamic _ratingComment;
  num? _userAverageRating;
  String? _vehicleType;
  ListData copyWith({
    num? id,
    String? pickupCity,
    String? package_image,
    String? notes,
    String? pickupArea,
    String? deliveryCity,
    String? deliveryArea,
    String? deliveryFee,
    String? price,
    String? createdAt,
    bool? canComplain,
    String? userName,
    String? userType,
    dynamic userImage,
    dynamic ratingValue,
    dynamic ratingComment,
    num? userAverageRating,
    String? vehicleType,
  }) =>
      ListData(
        id: id ?? _id,
        pickupCity: pickupCity ?? _pickupCity,
        package_image: package_image ?? _package_image,
        notes: notes ?? _notes,
        pickupArea: pickupArea ?? _pickupArea,
        deliveryCity: deliveryCity ?? _deliveryCity,
        deliveryArea: deliveryArea ?? _deliveryArea,
        deliveryFee: deliveryFee ?? _deliveryFee,
        price: price ?? _price,
        createdAt: createdAt ?? _createdAt,
        canComplain: canComplain ?? _canComplain,
        userName: userName ?? _userName,
        userType: userType ?? _userType,
        userImage: userImage ?? _userImage,
        ratingValue: ratingValue ?? _ratingValue,
        ratingComment: ratingComment ?? _ratingComment,
        userAverageRating: userAverageRating ?? _userAverageRating,
        vehicleType: vehicleType ?? _vehicleType,
      );
  num? get id => _id;
  String? get pickupCity => _pickupCity;
  String? get notes => _notes;
  String? get package_image => _package_image;
  String? get pickupArea => _pickupArea;
  String? get deliveryCity => _deliveryCity;
  String? get deliveryArea => _deliveryArea;
  String? get deliveryFee => _deliveryFee;
  String? get price => _price;
  String? get createdAt => _createdAt;
  bool? get canComplain => _canComplain;
  String? get userName => _userName;
  String? get userType => _userType;
  dynamic get userImage => _userImage;
  dynamic get ratingValue => _ratingValue;
  dynamic get ratingComment => _ratingComment;
  num? get userAverageRating => _userAverageRating;
  String? get vehicleType => _vehicleType;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['pickup_city'] = _pickupCity;
    map['pickup_area'] = _pickupArea;
    map['delivery_city'] = _deliveryCity;
    map['delivery_area'] = _deliveryArea;
    map['delivery_fee'] = _deliveryFee;
    map['notes'] = _notes;
    map['package_image'] = _package_image;
    map['price'] = _price;
    map['created_at'] = _createdAt;
    map['can_complain'] = _canComplain;
    map['user_name'] = _userName;
    map['user_type'] = _userType;
    map['user_image'] = _userImage;
    map['rating_value'] = _ratingValue;
    map['rating_comment'] = _ratingComment;
    map['user_average_rating'] = _userAverageRating;
    map['vehicle_type'] = _vehicleType;
    return map;
  }
}

class Stats {
  Stats({
    num? all,
    num? customerOrders,
    num? vendorOrders,
    num? managementOrders,
    num? driverOrders,
  }) {
    _all = all;
    _customerOrders = customerOrders;
    _vendorOrders = vendorOrders;
    _managementOrders = managementOrders;
    _driverOrders = driverOrders;
  }

  Stats.fromJson(dynamic json) {
    _all = json['all'];
    _customerOrders = json['customer_orders'];
    _vendorOrders = json['vendor_orders'];
    _managementOrders = json['management_orders'];
    _driverOrders = json['driver_orders'];
  }
  num? _all;
  num? _customerOrders;
  num? _vendorOrders;
  num? _managementOrders;
  num? _driverOrders;
  Stats copyWith(
          {num? all,
          num? customerOrders,
          num? vendorOrders,
          num? managementOrders,
          num? driverOrders}) =>
      Stats(
          all: all ?? _all,
          customerOrders: customerOrders ?? _customerOrders,
          vendorOrders: vendorOrders ?? _vendorOrders,
          managementOrders: managementOrders ?? _managementOrders,
          driverOrders: driverOrders ?? _driverOrders);
  num? get all => _all;
  num? get customerOrders => _customerOrders;
  num? get vendorOrders => _vendorOrders;
  num? get managementOrders => _managementOrders;
  num? get driverOrders => _driverOrders;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['all'] = _all;
    map['customer_orders'] = _customerOrders;
    map['vendor_orders'] = _vendorOrders;
    map['management_orders'] = _managementOrders;
    map['driver_orders'] = _driverOrders;
    return map;
  }
}
