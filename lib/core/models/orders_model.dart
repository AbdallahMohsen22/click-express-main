class OrdersModel {
  OrdersModel({
    num? status,
    String? msg,
    List<DataOrder>? data,
  }) {
    _status = status;
    _msg = msg;
    _data = data;
  }

  OrdersModel.fromJson(dynamic json) {
    _status = json['status'];
    _msg = json['msg'];
    if (json['data'] != null) {
      _data = [];
      json['data'].forEach((v) {
        _data!.add(DataOrder.fromJson(v));
      });
    }
  }
  num? _status;
  String? _msg;
  List<DataOrder>? _data;
  OrdersModel copyWith({
    num? status,
    String? msg,
    List<DataOrder>? data,
  }) =>
      OrdersModel(
        status: status ?? _status,
        msg: msg ?? _msg,
        data: data ?? _data,
      );
  num? get status => _status;
  String? get msg => _msg;
  List<DataOrder>? get data => _data;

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

class DataOrder {
  DataOrder({
    num? id,
    String? pickupCity,
    String? pickupPhone,
    String? notes,
    String? deliveryPhone,
    String? package_image,
    String? vehicle_type,
    String? pickupArea,
    var delivery_fee,
    var pickup_latitude,
    var pickup_longitude,
    var delivery_latitude,
    var delivery_longitude,
    String? deliveryCity,
    String? deliveryArea,
    String? price,
    String? status,
    String? trackingCode,
    String? createdAt,
    bool? canEdit,
    bool? canDelete,
    bool? canRate,
    Driver? driver,
  }) {
    _id = id;
    _pickupCity = pickupCity;
    _pickupPhone = pickupPhone;
    _vehicle_type = vehicle_type;
    _package_image = package_image;
    _deliveryPhone = deliveryPhone;
    _pickupArea = pickupArea;
    _pickup_latitude = pickup_latitude;
    _pickup_longitude = pickup_longitude;
    _delivery_latitude = delivery_latitude;
    _delivery_longitude = delivery_longitude;
    _deliveryCity = deliveryCity;
    _deliveryArea = deliveryArea;
    _notes = notes;
    _price = price;
    _delivery_fee = delivery_fee;
    _status = status;
    _trackingCode = trackingCode;
    _createdAt = createdAt;
    _canEdit = canEdit;
    _canDelete = canDelete;
    _canRate = canRate;
    _driver = driver;
  }

  DataOrder.fromJson(dynamic json) {
    _id = json['id'];
    _pickupCity = json['pickup_city'];
    _pickupArea = json['pickup_area'];
    _deliveryCity = json['delivery_city'];
    _deliveryArea = json['delivery_area'];
    _pickupPhone = json['pickupPhone'];
    _deliveryPhone = json['deliveryPhone'];
    _vehicle_type = json['vehicle_type'];
    _pickup_latitude = json['pickup_latitude'];
    _pickup_longitude = json['pickup_longitude'];
    _delivery_latitude = json['delivery_latitude'];
    _delivery_longitude = json['delivery_longitude'];
    _notes = json['notes'];
    _price = json['price'];
    _package_image = json['package_image'];
    _delivery_fee = json['delivery_fee'];
    _status = json['status'];
    _trackingCode = json['tracking_code'];
    _createdAt = json['created_at'];
    _canEdit = json['can_edit'];
    _canDelete = json['can_delete'];
    _canRate = json['can_rate'];
    _driver = json['driver'] != null ? Driver.fromJson(json['driver']) : null;
  }
  num? _id;
  String? _pickupCity;
  String? _pickupArea;
  String? _pickupPhone;
  String? _vehicle_type;
  String? _package_image;
  String? _deliveryPhone;
  var _pickup_latitude;
  var _pickup_longitude;
  var _delivery_latitude;
  var _delivery_longitude;
  var _notes;
  var _delivery_fee;
  String? _deliveryCity;
  String? _deliveryArea;
  String? _price;
  String? _status;
  String? _trackingCode;
  String? _createdAt;
  bool? _canEdit;
  bool? _canDelete;
  bool? _canRate;
  Driver? _driver;
  DataOrder copyWith({
    num? id,
    String? pickupCity,
    String? notes,
    String? vehicle_type,
    String? pickupArea,
    String? package_image,
    String? pickupPhone,
    String? deliveryPhone,
    String? deliveryCity,
    String? deliveryArea,
    var pickup_latitude,
    var pickup_longitude,
    var delivery_latitude,
    var delivery_longitude,
    var delivery_fee,
    String? price,
    String? status,
    String? trackingCode,
    String? createdAt,
    bool? canEdit,
    bool? canDelete,
    bool? canRate,
    Driver? driver,
  }) =>
      DataOrder(
        id: id ?? _id,
        pickupCity: pickupCity ?? _pickupCity,
        notes: notes ?? _notes,
        pickup_latitude: pickup_latitude ?? _pickup_latitude,
        pickup_longitude: pickup_longitude ?? _pickup_longitude,
        delivery_latitude: delivery_latitude ?? _delivery_latitude,
        delivery_longitude: delivery_longitude ?? _delivery_longitude,
        vehicle_type: vehicle_type ?? _vehicle_type,
        pickupPhone: pickupPhone ?? _pickupPhone,
        package_image: package_image ?? _package_image,
        deliveryPhone: deliveryPhone ?? _deliveryPhone,
        pickupArea: pickupArea ?? _pickupArea,
        deliveryCity: deliveryCity ?? _deliveryCity,
        deliveryArea: deliveryArea ?? _deliveryArea,
        price: price ?? _price,
        status: status ?? _status,
        delivery_fee: delivery_fee ?? _delivery_fee,
        trackingCode: trackingCode ?? _trackingCode,
        createdAt: createdAt ?? _createdAt,
        canEdit: canEdit ?? _canEdit,
        canDelete: canDelete ?? _canDelete,
        canRate: canRate ?? _canRate,
        driver: driver ?? _driver,
      );
  num? get id => _id;
  String? get pickupCity => _pickupCity;
  String? get notes => _notes;
  String? get package_image => _package_image;
  String? get vehicle_type => _vehicle_type;
  String? get pickupPhone => _pickupPhone;
  String? get deliveryPhone => _deliveryPhone;
  String? get pickupArea => _pickupArea;
  String? get deliveryCity => _deliveryCity;
  String? get deliveryArea => _deliveryArea;
  get delivery_fee => _delivery_fee;
  get pickup_longitude => _pickup_longitude;
  get pickup_latitude => _pickup_latitude;
  get delivery_latitude => _delivery_latitude;
  get delivery_longitude => _delivery_longitude;
  String? get price => _price;
  String? get status => _status;
  String? get trackingCode => _trackingCode;
  String? get createdAt => _createdAt;
  bool? get canEdit => _canEdit;
  bool? get canDelete => _canDelete;
  bool? get canRate => _canRate;
  Driver? get driver => _driver;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['pickupPhone'] = _pickupPhone;
    map['package_image'] = _package_image;
    map['deliveryPhone'] = _deliveryPhone;
    map['pickup_city'] = _pickupCity;
    map['pickup_area'] = _pickupArea;
    map['delivery_city'] = _deliveryCity;
    map['delivery_area'] = _deliveryArea;
    map['vehicle_type'] = _vehicle_type;
    map['pickup_latitude'] = _pickup_latitude;
    map['pickup_longitude'] = _pickup_longitude;
    map['delivery_latitude'] = _delivery_latitude;
    map['delivery_longitude'] = _delivery_longitude;
    map['price'] = _price;
    map['notes'] = _notes;
    map['delivery_fee'] = _delivery_fee;
    map['status'] = _status;
    map['tracking_code'] = _trackingCode;
    map['created_at'] = _createdAt;
    map['can_edit'] = _canEdit;
    map['can_delete'] = _canDelete;
    map['can_rate'] = _canRate;
    if (_driver != null) {
      map['driver'] = _driver!.toJson();
    }
    return map;
  }
}

class Driver {
  Driver({
    num? id,
    String? name,
    String? phone,
    String? whatsappLink,
    String? vehicleType,
    String? vehiclePlate,
    String? profileImage,
    num? rate,
  }) {
    _id = id;
    _name = name;
    _phone = phone;
    _whatsappLink = whatsappLink;
    _vehicleType = vehicleType;
    _vehiclePlate = vehiclePlate;
    _profileImage = profileImage;
    _rate = rate;
  }

  Driver.fromJson(dynamic json) {
    _id = json['id'];
    _phone = json['phone'];
    _name = json['name'];
    _whatsappLink = json['whatsapp_link'];
    _vehicleType = json['vehicle_type'];
    _vehiclePlate = json['vehicle_plate'];
    _profileImage = json['profile_image'];
    _rate = json['rate'];
  }
  num? _id;
  String? _name;
  String? _phone;
  String? _whatsappLink;
  String? _vehicleType;
  String? _vehiclePlate;
  String? _profileImage;
  num? _rate;
  Driver copyWith({
    num? id,
    String? name,
    String? phone,
    String? whatsappLink,
    String? vehicleType,
    String? vehiclePlate,
    String? profileImage,
    num? rate,
  }) =>
      Driver(
        id: id ?? _id,
        name: name ?? _name,
        phone: phone ?? _phone,
        whatsappLink: whatsappLink ?? _whatsappLink,
        vehicleType: vehicleType ?? _vehicleType,
        vehiclePlate: vehiclePlate ?? _vehiclePlate,
        profileImage: profileImage ?? _profileImage,
        rate: rate ?? _rate,
      );
  num? get id => _id;
  String? get name => _name;
  String? get phone => _phone;
  String? get whatsappLink => _whatsappLink;
  String? get vehicleType => _vehicleType;
  String? get vehiclePlate => _vehiclePlate;
  String? get profileImage => _profileImage;
  num? get rate => _rate;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    map['phone'] = _phone;
    map['whatsapp_link'] = _whatsappLink;
    map['vehicle_type'] = _vehicleType;
    map['vehicle_plate'] = _vehiclePlate;
    map['profile_image'] = _profileImage;
    map['rate'] = _rate;
    return map;
  }
}
