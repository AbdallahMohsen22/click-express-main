class TrackingModel {
  TrackingModel({
    Order? order,
    num? driverLatitude,
    num? driverLongitude,
  }) {
    _order = order;
    _driverLatitude = driverLatitude;
    _driverLongitude = driverLongitude;
  }

  TrackingModel.fromJson(dynamic json) {
    _order = json['order'] != null ? Order.fromJson(json['order']) : null;
    _driverLatitude = json['driver_latitude'];
    _driverLongitude = json['driver_longitude'];
  }
  Order? _order;
  var _driverLatitude;
  var _driverLongitude;
  TrackingModel copyWith({
    Order? order,
    var driverLatitude,
    var driverLongitude,
  }) =>
      TrackingModel(
        order: order ?? _order,
        driverLatitude: driverLatitude ?? _driverLatitude,
        driverLongitude: driverLongitude ?? _driverLongitude,
      );
  Order? get order => _order;
  get driverLatitude => _driverLatitude;
  get driverLongitude => _driverLongitude;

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
    String? notes,
    String? createdAt,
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
  String? _notes;
  String? _createdAt;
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
    String? notes,
    String? createdAt,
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
  String? get notes => _notes;
  String? get createdAt => _createdAt;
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

class Addresses {
  Addresses({
    String? pickupCity,
    String? pickupArea,
    String? pickupName,
    String? pickupPhone,
    dynamic pickupLatitude,
    dynamic pickupLongitude,
    String? deliveryCity,
    String? deliveryArea,
    String? deliveryName,
    String? deliveryPhone,
    dynamic deliveryLatitude,
    dynamic deliveryLongitude,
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
  dynamic _pickupLatitude;
  dynamic _pickupLongitude;
  String? _deliveryCity;
  String? _deliveryArea;
  String? _deliveryName;
  String? _deliveryPhone;
  dynamic _deliveryLatitude;
  dynamic _deliveryLongitude;
  Addresses copyWith({
    String? pickupCity,
    String? pickupArea,
    String? pickupName,
    String? pickupPhone,
    dynamic pickupLatitude,
    dynamic pickupLongitude,
    String? deliveryCity,
    String? deliveryArea,
    String? deliveryName,
    String? deliveryPhone,
    dynamic deliveryLatitude,
    dynamic deliveryLongitude,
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
  dynamic get pickupLatitude => _pickupLatitude;
  dynamic get pickupLongitude => _pickupLongitude;
  String? get deliveryCity => _deliveryCity;
  String? get deliveryArea => _deliveryArea;
  String? get deliveryName => _deliveryName;
  String? get deliveryPhone => _deliveryPhone;
  dynamic get deliveryLatitude => _deliveryLatitude;
  dynamic get deliveryLongitude => _deliveryLongitude;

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

/// latitude : "32.0728000"
/// longitude : "36.0870000"

class DriverLocation {
  DriverLocation({
    var latitude,
    var longitude,
  }) {
    _latitude = latitude;
    _longitude = longitude;
  }

  DriverLocation.fromJson(dynamic json) {
    _latitude = json['latitude'];
    _longitude = json['longitude'];
  }
  var _latitude;
  var _longitude;
  DriverLocation copyWith({
    var latitude,
    var longitude,
  }) =>
      DriverLocation(
        latitude: latitude ?? _latitude,
        longitude: longitude ?? _longitude,
      );
  get latitude => _latitude;
  get longitude => _longitude;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['latitude'] = _latitude;
    map['longitude'] = _longitude;
    return map;
  }
}

/// name : "محمد احمد"
/// image : "uploads/licenses/driver1_license.jpg"
/// phone : "0799643891"
/// whatsapp_link : "https://wa.me/+9620799643891"
/// rating : 0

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

class Customer {
  Customer({
    dynamic name,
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
  dynamic _name;
  String? _phone;
  String? _whatsappLink;
  dynamic _image;
  num? _rating;
  Customer copyWith({
    dynamic name,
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
  dynamic get name => _name;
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
