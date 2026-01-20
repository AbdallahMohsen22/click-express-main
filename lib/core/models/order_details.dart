class OrderDetails {
  OrderDetails({
    num? status,
    String? msg,
    DataDetails? data,
  }) {
    _status = status;
    _msg = msg;
    _data = data;
  }

  OrderDetails.fromJson(dynamic json) {
    _status = json['status'];
    _msg = json['msg'];
    _data = json['data'] != null ? DataDetails.fromJson(json['data']) : null;
  }
  num? _status;
  String? _msg;
  DataDetails? _data;
  OrderDetails copyWith({
    num? status,
    String? msg,
    DataDetails? data,
  }) =>
      OrderDetails(
        status: status ?? _status,
        msg: msg ?? _msg,
        data: data ?? _data,
      );
  num? get status => _status;
  String? get msg => _msg;
  DataDetails? get data => _data;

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

class DataDetails {
  DataDetails({
    num? id,
    String? pickupCity,
    String? pickupArea,
    String? deliveryCity,
    String? deliveryArea,
    String? notes,
    String? vehicleType,
    String? pickupPhone,
    String? deliveryPhone,
    String? pickupWhatsappLink,
    String? deliveryWhatsappLink,
    String? price,
    String? deliveryFee,
    String? status,
    String? trackingCode,
    String? createdAt,
    String? packageImage,
    bool? canEdit,
    bool? canDelete,
    bool? canRate,
    String? pickupLatitude,
    String? pickupLongitude,
    dynamic deliveryLatitude,
    dynamic deliveryLongitude,
    Customer? customer,
    Driver? driver,
  }) {
    _id = id;
    _pickupCity = pickupCity;
    _pickupArea = pickupArea;
    _deliveryCity = deliveryCity;
    _deliveryArea = deliveryArea;
    _notes = notes;
    _vehicleType = vehicleType;
    _pickupPhone = pickupPhone;
    _deliveryPhone = deliveryPhone;
    _pickupWhatsappLink = pickupWhatsappLink;
    _deliveryWhatsappLink = deliveryWhatsappLink;
    _price = price;
    _deliveryFee = deliveryFee;
    _status = status;
    _trackingCode = trackingCode;
    _createdAt = createdAt;
    _packageImage = packageImage;
    _canEdit = canEdit;
    _canDelete = canDelete;
    _canRate = canRate;
    _pickupLatitude = pickupLatitude;
    _pickupLongitude = pickupLongitude;
    _deliveryLatitude = deliveryLatitude;
    _deliveryLongitude = deliveryLongitude;
    _customer = customer;
    _driver = driver;
  }

  DataDetails.fromJson(dynamic json) {
    _id = json['id'];
    _pickupCity = json['pickup_city'];
    _pickupArea = json['pickup_area'];
    _deliveryCity = json['delivery_city'];
    _deliveryArea = json['delivery_area'];
    _notes = json['notes'];
    _vehicleType = json['vehicle_type'];
    _pickupPhone = json['pickupPhone'];
    _deliveryPhone = json['deliveryPhone'];
    _pickupWhatsappLink = json['pickup_whatsapp_link'];
    _deliveryWhatsappLink = json['delivery_whatsapp_link'];
    _price = json['price'];
    _deliveryFee = json['delivery_fee'];
    _status = json['status'];
    _trackingCode = json['tracking_code'];
    _createdAt = json['created_at'];
    _packageImage = json['package_image '];
    _canEdit = json['can_edit'];
    _canDelete = json['can_delete'];
    _canRate = json['can_rate'];
    _pickupLatitude = json['pickup_latitude'];
    _pickupLongitude = json['pickup_longitude'];
    _deliveryLatitude = json['delivery_latitude'];
    _deliveryLongitude = json['delivery_longitude'];
    _customer =
        json['customer'] != null ? Customer.fromJson(json['customer']) : null;
    _driver = json['driver'] != null ? Driver.fromJson(json['driver']) : null;
  }
  num? _id;
  String? _pickupCity;
  String? _pickupArea;
  String? _deliveryCity;
  String? _deliveryArea;
  String? _notes;
  String? _vehicleType;
  String? _pickupPhone;
  String? _deliveryPhone;
  String? _pickupWhatsappLink;
  String? _deliveryWhatsappLink;
  String? _price;
  String? _deliveryFee;
  String? _status;
  String? _trackingCode;
  String? _createdAt;
  String? _packageImage;
  bool? _canEdit;
  bool? _canDelete;
  bool? _canRate;
  String? _pickupLatitude;
  String? _pickupLongitude;
  dynamic _deliveryLatitude;
  dynamic _deliveryLongitude;
  Customer? _customer;
  Driver? _driver;
  DataDetails copyWith({
    num? id,
    String? pickupCity,
    String? pickupArea,
    String? deliveryCity,
    String? deliveryArea,
    String? notes,
    String? vehicleType,
    String? pickupPhone,
    String? deliveryPhone,
    String? pickupWhatsappLink,
    String? deliveryWhatsappLink,
    String? price,
    String? deliveryFee,
    String? status,
    String? trackingCode,
    String? createdAt,
    String? packageImage,
    bool? canEdit,
    bool? canDelete,
    bool? canRate,
    String? pickupLatitude,
    String? pickupLongitude,
    dynamic deliveryLatitude,
    dynamic deliveryLongitude,
    Customer? customer,
    Driver? driver,
  }) =>
      DataDetails(
        id: id ?? _id,
        pickupCity: pickupCity ?? _pickupCity,
        pickupArea: pickupArea ?? _pickupArea,
        deliveryCity: deliveryCity ?? _deliveryCity,
        deliveryArea: deliveryArea ?? _deliveryArea,
        notes: notes ?? _notes,
        vehicleType: vehicleType ?? _vehicleType,
        pickupPhone: pickupPhone ?? _pickupPhone,
        deliveryPhone: deliveryPhone ?? _deliveryPhone,
        pickupWhatsappLink: pickupWhatsappLink ?? _pickupWhatsappLink,
        deliveryWhatsappLink: deliveryWhatsappLink ?? _deliveryWhatsappLink,
        price: price ?? _price,
        deliveryFee: deliveryFee ?? _deliveryFee,
        status: status ?? _status,
        trackingCode: trackingCode ?? _trackingCode,
        createdAt: createdAt ?? _createdAt,
        packageImage: packageImage ?? _packageImage,
        canEdit: canEdit ?? _canEdit,
        canDelete: canDelete ?? _canDelete,
        canRate: canRate ?? _canRate,
        pickupLatitude: pickupLatitude ?? _pickupLatitude,
        pickupLongitude: pickupLongitude ?? _pickupLongitude,
        deliveryLatitude: deliveryLatitude ?? _deliveryLatitude,
        deliveryLongitude: deliveryLongitude ?? _deliveryLongitude,
        customer: customer ?? _customer,
        driver: driver ?? _driver,
      );
  num? get id => _id;
  String? get pickupCity => _pickupCity;
  String? get pickupArea => _pickupArea;
  String? get deliveryCity => _deliveryCity;
  String? get deliveryArea => _deliveryArea;
  String? get notes => _notes;
  String? get vehicleType => _vehicleType;
  String? get pickupPhone => _pickupPhone;
  String? get deliveryPhone => _deliveryPhone;
  String? get pickupWhatsappLink => _pickupWhatsappLink;
  String? get deliveryWhatsappLink => _deliveryWhatsappLink;
  String? get price => _price;
  String? get deliveryFee => _deliveryFee;
  String? get status => _status;
  String? get trackingCode => _trackingCode;
  String? get createdAt => _createdAt;
  String? get packageImage => _packageImage;
  bool? get canEdit => _canEdit;
  bool? get canDelete => _canDelete;
  bool? get canRate => _canRate;
  String? get pickupLatitude => _pickupLatitude;
  String? get pickupLongitude => _pickupLongitude;
  dynamic get deliveryLatitude => _deliveryLatitude;
  dynamic get deliveryLongitude => _deliveryLongitude;
  Customer? get customer => _customer;
  Driver? get driver => _driver;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['pickup_city'] = _pickupCity;
    map['pickup_area'] = _pickupArea;
    map['delivery_city'] = _deliveryCity;
    map['delivery_area'] = _deliveryArea;
    map['notes'] = _notes;
    map['vehicle_type'] = _vehicleType;
    map['pickupPhone'] = _pickupPhone;
    map['deliveryPhone'] = _deliveryPhone;
    map['pickup_whatsapp_link'] = _pickupWhatsappLink;
    map['delivery_whatsapp_link'] = _deliveryWhatsappLink;
    map['price'] = _price;
    map['delivery_fee'] = _deliveryFee;
    map['status'] = _status;
    map['tracking_code'] = _trackingCode;
    map['created_at'] = _createdAt;
    map['package_image '] = _packageImage;
    map['can_edit'] = _canEdit;
    map['can_delete'] = _canDelete;
    map['can_rate'] = _canRate;
    map['pickup_latitude'] = _pickupLatitude;
    map['pickup_longitude'] = _pickupLongitude;
    map['delivery_latitude'] = _deliveryLatitude;
    map['delivery_longitude'] = _deliveryLongitude;
    if (_customer != null) {
      map['customer'] = _customer!.toJson();
    }
    if (_driver != null) {
      map['driver'] = _driver!.toJson();
    }
    return map;
  }
}

class Driver {
  Driver({
    dynamic id,
    dynamic name,
    dynamic whatsappLink,
    dynamic vehicleType,
    dynamic vehiclePlate,
    dynamic profileImage,
    dynamic deliveryDate,
    dynamic rate,
  }) {
    _id = id;
    _name = name;
    _whatsappLink = whatsappLink;
    _vehicleType = vehicleType;
    _vehiclePlate = vehiclePlate;
    _profileImage = profileImage;
    _deliveryDate = deliveryDate;
    _rate = rate;
  }

  Driver.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
    _whatsappLink = json['whatsapp_link'];
    _vehicleType = json['vehicle_type'];
    _vehiclePlate = json['vehicle_plate'];
    _profileImage = json['profile_image'];
    _deliveryDate = json['delivery_date'];
    _rate = json['rate'];
  }
  dynamic _id;
  dynamic _name;
  dynamic _whatsappLink;
  dynamic _vehicleType;
  dynamic _vehiclePlate;
  dynamic _profileImage;
  dynamic _deliveryDate;
  dynamic _rate;
  Driver copyWith({
    dynamic id,
    dynamic name,
    dynamic whatsappLink,
    dynamic vehicleType,
    dynamic vehiclePlate,
    dynamic profileImage,
    dynamic deliveryDate,
    dynamic rate,
  }) =>
      Driver(
        id: id ?? _id,
        name: name ?? _name,
        whatsappLink: whatsappLink ?? _whatsappLink,
        vehicleType: vehicleType ?? _vehicleType,
        vehiclePlate: vehiclePlate ?? _vehiclePlate,
        profileImage: profileImage ?? _profileImage,
        deliveryDate: deliveryDate ?? _deliveryDate,
        rate: rate ?? _rate,
      );
  dynamic get id => _id;
  dynamic get name => _name;
  dynamic get whatsappLink => _whatsappLink;
  dynamic get vehicleType => _vehicleType;
  dynamic get vehiclePlate => _vehiclePlate;
  dynamic get profileImage => _profileImage;
  dynamic get deliveryDate => _deliveryDate;
  dynamic get rate => _rate;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    map['whatsapp_link'] = _whatsappLink;
    map['vehicle_type'] = _vehicleType;
    map['vehicle_plate'] = _vehiclePlate;
    map['profile_image'] = _profileImage;
    map['delivery_date'] = _deliveryDate;
    map['rate'] = _rate;
    return map;
  }
}

class Customer {
  Customer({
    num? id,
    String? name,
    String? phone,
    String? whatsappLink,
    String? email,
    String? profileImage,
  }) {
    _id = id;
    _name = name;
    _phone = phone;
    _whatsappLink = whatsappLink;
    _email = email;
    _profileImage = profileImage;
  }

  Customer.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
    _phone = json['phone'];
    _whatsappLink = json['whatsapp_link'];
    _email = json['email'];
    _profileImage = json['profile_image'];
  }
  num? _id;
  String? _name;
  String? _phone;
  String? _whatsappLink;
  String? _email;
  String? _profileImage;
  Customer copyWith({
    num? id,
    String? name,
    String? phone,
    String? whatsappLink,
    String? email,
    String? profileImage,
  }) =>
      Customer(
        id: id ?? _id,
        name: name ?? _name,
        phone: phone ?? _phone,
        whatsappLink: whatsappLink ?? _whatsappLink,
        email: email ?? _email,
        profileImage: profileImage ?? _profileImage,
      );
  num? get id => _id;
  String? get name => _name;
  String? get phone => _phone;
  String? get whatsappLink => _whatsappLink;
  String? get email => _email;
  String? get profileImage => _profileImage;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    map['phone'] = _phone;
    map['whatsapp_link'] = _whatsappLink;
    map['email'] = _email;
    map['profile_image'] = _profileImage;
    return map;
  }
}
