class ActiveOrder {
  ActiveOrder({
    num? status,
    String? msg,
    Data? data,
  }) {
    _status = status;
    _msg = msg;
    _data = data;
  }

  ActiveOrder.fromJson(dynamic json) {
    _status = json['status'];
    _msg = json['msg'];
    _data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
  num? _status;
  String? _msg;
  Data? _data;
  ActiveOrder copyWith({
    num? status,
    String? msg,
    Data? data,
  }) =>
      ActiveOrder(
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
    bool? hasActiveOrder,
    num? orderId,
    String? userType,
    bool? isOwner,
    bool? isDriver,
    Tracking? tracking,
  }) {
    _hasActiveOrder = hasActiveOrder;
    _orderId = orderId;
    _userType = userType;
    _isOwner = isOwner;
    _isDriver = isDriver;
    _tracking = tracking;
  }

  Data.fromJson(dynamic json) {
    _hasActiveOrder = json['has_active_order'];
    _orderId = json['order_id'];
    _userType = json['user_type'];
    _isOwner = json['is_owner'];
    _isDriver = json['is_driver'];
    _tracking =
        json['tracking'] != null ? Tracking.fromJson(json['tracking']) : null;
  }
  bool? _hasActiveOrder;
  num? _orderId;
  String? _userType;
  bool? _isOwner;
  bool? _isDriver;
  Tracking? _tracking;
  Data copyWith({
    bool? hasActiveOrder,
    num? orderId,
    String? userType,
    bool? isOwner,
    bool? isDriver,
    Tracking? tracking,
  }) =>
      Data(
        hasActiveOrder: hasActiveOrder ?? _hasActiveOrder,
        orderId: orderId ?? _orderId,
        userType: userType ?? _userType,
        isOwner: isOwner ?? _isOwner,
        isDriver: isDriver ?? _isDriver,
        tracking: tracking ?? _tracking,
      );
  bool? get hasActiveOrder => _hasActiveOrder;
  num? get orderId => _orderId;
  String? get userType => _userType;
  bool? get isOwner => _isOwner;
  bool? get isDriver => _isDriver;
  Tracking? get tracking => _tracking;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['has_active_order'] = _hasActiveOrder;
    map['order_id'] = _orderId;
    map['user_type'] = _userType;
    map['is_owner'] = _isOwner;
    map['is_driver'] = _isDriver;
    if (_tracking != null) {
      map['tracking'] = _tracking!.toJson();
    }
    return map;
  }
}

class Tracking {
  Tracking({
    Order? order,
    String? driverLatitude,
    String? driverLongitude,
  }) {
    _order = order;
    _driverLatitude = driverLatitude;
    _driverLongitude = driverLongitude;
  }

  Tracking.fromJson(dynamic json) {
    _order = json['order'] != null ? Order.fromJson(json['order']) : null;
    _driverLatitude = json['driver_latitude'];
    _driverLongitude = json['driver_longitude'];
  }
  Order? _order;
  String? _driverLatitude;
  String? _driverLongitude;
  Tracking copyWith({
    Order? order,
    String? driverLatitude,
    String? driverLongitude,
  }) =>
      Tracking(
        order: order ?? _order,
        driverLatitude: driverLatitude ?? _driverLatitude,
        driverLongitude: driverLongitude ?? _driverLongitude,
      );
  Order? get order => _order;
  String? get driverLatitude => _driverLatitude;
  String? get driverLongitude => _driverLongitude;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_order != null) {
      map['order'] = _order!.toJson();
    }
    map['driver_latitude'] = _driverLatitude;
    map['driver_longitude'] = _driverLongitude;
    return map;
  }
}

class Order {
  Order({
    num? id,
    String? trackingCode,
    String? orderType,
    String? deliveryType,
    String? price,
    String? deliveryFee,
    String? status,
    String? vehicleType,
    dynamic notes,
    String? createdAt,
    String? packageImage,
    Customer? customer,
    Driver? driver,
    DriverLocation? driverLocation,
    List<Addresses>? addresses,
  }) {
    _id = id;
    _trackingCode = trackingCode;
    _orderType = orderType;
    _deliveryType = deliveryType;
    _price = price;
    _deliveryFee = deliveryFee;
    _status = status;
    _vehicleType = vehicleType;
    _notes = notes;
    _createdAt = createdAt;
    _packageImage = packageImage;
    _customer = customer;
    _driver = driver;
    _driverLocation = driverLocation;
    _addresses = addresses;
  }

  Order.fromJson(dynamic json) {
    _id = json['id'];
    _trackingCode = json['tracking_code'];
    _orderType = json['order_type'];
    _deliveryType = json['delivery_type'];
    _price = json['price'];
    _deliveryFee = json['delivery_fee'];
    _status = json['status'];
    _vehicleType = json['vehicle_type'];
    _notes = json['notes'];
    _createdAt = json['created_at'];
    _packageImage = json['package_image'];
    _customer =
        json['customer'] != null ? Customer.fromJson(json['customer']) : null;
    _driver = json['driver'] != null ? Driver.fromJson(json['driver']) : null;
    _driverLocation = json['driver_location'] != null
        ? DriverLocation.fromJson(json['driver_location'])
        : null;
    if (json['addresses'] != null) {
      _addresses = [];
      json['addresses'].forEach((v) {
        _addresses!.add(Addresses.fromJson(v));
      });
    }
  }
  num? _id;
  String? _trackingCode;
  String? _orderType;
  String? _deliveryType;
  String? _price;
  String? _deliveryFee;
  String? _status;
  String? _vehicleType;
  dynamic _notes;
  String? _createdAt;
  String? _packageImage;
  Customer? _customer;
  Driver? _driver;
  DriverLocation? _driverLocation;
  List<Addresses>? _addresses;
  Order copyWith({
    num? id,
    String? trackingCode,
    String? orderType,
    String? deliveryType,
    String? price,
    String? deliveryFee,
    String? status,
    String? vehicleType,
    dynamic notes,
    String? createdAt,
    String? packageImage,
    Customer? customer,
    Driver? driver,
    DriverLocation? driverLocation,
    List<Addresses>? addresses,
  }) =>
      Order(
        id: id ?? _id,
        trackingCode: trackingCode ?? _trackingCode,
        orderType: orderType ?? _orderType,
        deliveryType: deliveryType ?? _deliveryType,
        price: price ?? _price,
        deliveryFee: deliveryFee ?? _deliveryFee,
        status: status ?? _status,
        vehicleType: vehicleType ?? _vehicleType,
        notes: notes ?? _notes,
        createdAt: createdAt ?? _createdAt,
        packageImage: packageImage ?? _packageImage,
        customer: customer ?? _customer,
        driver: driver ?? _driver,
        driverLocation: driverLocation ?? _driverLocation,
        addresses: addresses ?? _addresses,
      );
  num? get id => _id;
  String? get trackingCode => _trackingCode;
  String? get orderType => _orderType;
  String? get deliveryType => _deliveryType;
  String? get price => _price;
  String? get deliveryFee => _deliveryFee;
  String? get status => _status;
  String? get vehicleType => _vehicleType;
  dynamic get notes => _notes;
  String? get createdAt => _createdAt;
  String? get packageImage => _packageImage;
  Customer? get customer => _customer;
  Driver? get driver => _driver;
  DriverLocation? get driverLocation => _driverLocation;
  List<Addresses>? get addresses => _addresses;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['tracking_code'] = _trackingCode;
    map['order_type'] = _orderType;
    map['delivery_type'] = _deliveryType;
    map['price'] = _price;
    map['delivery_fee'] = _deliveryFee;
    map['status'] = _status;
    map['vehicle_type'] = _vehicleType;
    map['notes'] = _notes;
    map['created_at'] = _createdAt;
    map['package_image'] = _packageImage;
    if (_customer != null) {
      map['customer'] = _customer!.toJson();
    }
    if (_driver != null) {
      map['driver'] = _driver!.toJson();
    }
    if (_driverLocation != null) {
      map['driver_location'] = _driverLocation!.toJson();
    }
    if (_addresses != null) {
      map['addresses'] = _addresses!.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

/// pickup_city : "عمان"
/// pickup_area : "اقفص"
/// pickup_name : "خلف"
/// pickup_phone : "+96275432"
/// pickup_latitude : "30.3200000"
/// pickup_longitude : "25.7000000"
/// delivery_city : "عمان"
/// delivery_area : "جرلد"
/// delivery_name : null
/// delivery_phone : "0787654321"
/// delivery_latitude : "68.0000000"
/// delivery_longitude : "35.0000000"

class Addresses {
  Addresses({
    String? pickupCity,
    String? pickupArea,
    String? pickupName,
    String? pickupPhone,
    String? pickupLatitude,
    String? pickupLongitude,
    String? deliveryCity,
    String? deliveryArea,
    dynamic deliveryName,
    String? deliveryPhone,
    String? deliveryLatitude,
    String? deliveryLongitude,
  }) {
    _pickupCity = pickupCity;
    _pickupArea = pickupArea;
    _pickupName = pickupName;
    _pickupPhone = pickupPhone;
    _pickupLatitude = pickupLatitude;
    _pickupLongitude = pickupLongitude;
    _deliveryCity = deliveryCity;
    _deliveryArea = deliveryArea;
    _deliveryName = deliveryName;
    _deliveryPhone = deliveryPhone;
    _deliveryLatitude = deliveryLatitude;
    _deliveryLongitude = deliveryLongitude;
  }

  Addresses.fromJson(dynamic json) {
    _pickupCity = json['pickup_city'];
    _pickupArea = json['pickup_area'];
    _pickupName = json['pickup_name'];
    _pickupPhone = json['pickup_phone'];
    _pickupLatitude = json['pickup_latitude'];
    _pickupLongitude = json['pickup_longitude'];
    _deliveryCity = json['delivery_city'];
    _deliveryArea = json['delivery_area'];
    _deliveryName = json['delivery_name'];
    _deliveryPhone = json['delivery_phone'];
    _deliveryLatitude = json['delivery_latitude'];
    _deliveryLongitude = json['delivery_longitude'];
  }
  String? _pickupCity;
  String? _pickupArea;
  String? _pickupName;
  String? _pickupPhone;
  String? _pickupLatitude;
  String? _pickupLongitude;
  String? _deliveryCity;
  String? _deliveryArea;
  dynamic _deliveryName;
  String? _deliveryPhone;
  String? _deliveryLatitude;
  String? _deliveryLongitude;
  Addresses copyWith({
    String? pickupCity,
    String? pickupArea,
    String? pickupName,
    String? pickupPhone,
    String? pickupLatitude,
    String? pickupLongitude,
    String? deliveryCity,
    String? deliveryArea,
    dynamic deliveryName,
    String? deliveryPhone,
    String? deliveryLatitude,
    String? deliveryLongitude,
  }) =>
      Addresses(
        pickupCity: pickupCity ?? _pickupCity,
        pickupArea: pickupArea ?? _pickupArea,
        pickupName: pickupName ?? _pickupName,
        pickupPhone: pickupPhone ?? _pickupPhone,
        pickupLatitude: pickupLatitude ?? _pickupLatitude,
        pickupLongitude: pickupLongitude ?? _pickupLongitude,
        deliveryCity: deliveryCity ?? _deliveryCity,
        deliveryArea: deliveryArea ?? _deliveryArea,
        deliveryName: deliveryName ?? _deliveryName,
        deliveryPhone: deliveryPhone ?? _deliveryPhone,
        deliveryLatitude: deliveryLatitude ?? _deliveryLatitude,
        deliveryLongitude: deliveryLongitude ?? _deliveryLongitude,
      );
  String? get pickupCity => _pickupCity;
  String? get pickupArea => _pickupArea;
  String? get pickupName => _pickupName;
  String? get pickupPhone => _pickupPhone;
  String? get pickupLatitude => _pickupLatitude;
  String? get pickupLongitude => _pickupLongitude;
  String? get deliveryCity => _deliveryCity;
  String? get deliveryArea => _deliveryArea;
  dynamic get deliveryName => _deliveryName;
  String? get deliveryPhone => _deliveryPhone;
  String? get deliveryLatitude => _deliveryLatitude;
  String? get deliveryLongitude => _deliveryLongitude;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['pickup_city'] = _pickupCity;
    map['pickup_area'] = _pickupArea;
    map['pickup_name'] = _pickupName;
    map['pickup_phone'] = _pickupPhone;
    map['pickup_latitude'] = _pickupLatitude;
    map['pickup_longitude'] = _pickupLongitude;
    map['delivery_city'] = _deliveryCity;
    map['delivery_area'] = _deliveryArea;
    map['delivery_name'] = _deliveryName;
    map['delivery_phone'] = _deliveryPhone;
    map['delivery_latitude'] = _deliveryLatitude;
    map['delivery_longitude'] = _deliveryLongitude;
    return map;
  }
}

/// latitude : "30.7414174"
/// longitude : "31.2587649"

class DriverLocation {
  DriverLocation({
    String? latitude,
    String? longitude,
  }) {
    _latitude = latitude;
    _longitude = longitude;
  }

  DriverLocation.fromJson(dynamic json) {
    _latitude = json['latitude'];
    _longitude = json['longitude'];
  }
  String? _latitude;
  String? _longitude;
  DriverLocation copyWith({
    String? latitude,
    String? longitude,
  }) =>
      DriverLocation(
        latitude: latitude ?? _latitude,
        longitude: longitude ?? _longitude,
      );
  String? get latitude => _latitude;
  String? get longitude => _longitude;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['latitude'] = _latitude;
    map['longitude'] = _longitude;
    return map;
  }
}

class Driver {
  Driver({
    String? name,
    String? image,
    String? phone,
    String? whatsappLink,
    num? rating,
  }) {
    _name = name;
    _image = image;
    _phone = phone;
    _whatsappLink = whatsappLink;
    _rating = rating;
  }

  Driver.fromJson(dynamic json) {
    _name = json['name'];
    _image = json['image'];
    _phone = json['phone'];
    _whatsappLink = json['whatsapp_link'];
    _rating = json['rating'];
  }
  String? _name;
  String? _image;
  String? _phone;
  String? _whatsappLink;
  num? _rating;
  Driver copyWith({
    String? name,
    String? image,
    String? phone,
    String? whatsappLink,
    num? rating,
  }) =>
      Driver(
        name: name ?? _name,
        image: image ?? _image,
        phone: phone ?? _phone,
        whatsappLink: whatsappLink ?? _whatsappLink,
        rating: rating ?? _rating,
      );
  String? get name => _name;
  String? get image => _image;
  String? get phone => _phone;
  String? get whatsappLink => _whatsappLink;
  num? get rating => _rating;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = _name;
    map['image'] = _image;
    map['phone'] = _phone;
    map['whatsapp_link'] = _whatsappLink;
    map['rating'] = _rating;
    return map;
  }
}

/// name : "احمد المصري"
/// phone : "0715354854"
/// whatsapp_link : "https://wa.me/+9630715354854"
/// image : null
/// rating : 0

class Customer {
  Customer({
    String? name,
    String? phone,
    String? whatsappLink,
    dynamic image,
    num? rating,
  }) {
    _name = name;
    _phone = phone;
    _whatsappLink = whatsappLink;
    _image = image;
    _rating = rating;
  }

  Customer.fromJson(dynamic json) {
    _name = json['name'];
    _phone = json['phone'];
    _whatsappLink = json['whatsapp_link'];
    _image = json['image'];
    _rating = json['rating'];
  }
  String? _name;
  String? _phone;
  String? _whatsappLink;
  dynamic _image;
  num? _rating;
  Customer copyWith({
    String? name,
    String? phone,
    String? whatsappLink,
    dynamic image,
    num? rating,
  }) =>
      Customer(
        name: name ?? _name,
        phone: phone ?? _phone,
        whatsappLink: whatsappLink ?? _whatsappLink,
        image: image ?? _image,
        rating: rating ?? _rating,
      );
  String? get name => _name;
  String? get phone => _phone;
  String? get whatsappLink => _whatsappLink;
  dynamic get image => _image;
  num? get rating => _rating;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = _name;
    map['phone'] = _phone;
    map['whatsapp_link'] = _whatsappLink;
    map['image'] = _image;
    map['rating'] = _rating;
    return map;
  }
}
