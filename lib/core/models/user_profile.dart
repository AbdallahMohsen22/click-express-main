class UserProfile {
  UserProfile({
    num? status,
    String? msg,
    Data? data,
  }) {
    _status = status;
    _msg = msg;
    _data = data;
  }

  UserProfile.fromJson(dynamic json) {
    _status = json['status'];
    _msg = json['msg'];
    _data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
  num? _status;
  String? _msg;
  Data? _data;
  UserProfile copyWith({
    num? status,
    String? msg,
    Data? data,
  }) =>
      UserProfile(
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
  Data(
      {num? id,
      num? number_of_notification,
      String? phone,
      String? email,
      String? type,
      num? isActive,
      num? isVerifiedId,
      Profile? profile,
      String? createdAt,
      String? user_code_status,
      var user_code}) {
    _id = id;
    _number_of_notification = number_of_notification;
    _phone = phone;
    _type = type;
    _email = email;
    _isActive = isActive;
    _isVerifiedId = isVerifiedId;
    _profile = profile;
    _user_code = user_code;
    _user_code_status = user_code_status;
    _createdAt = createdAt;
  }

  Data.fromJson(dynamic json) {
    _id = json['id'];
    _number_of_notification = json['number_of_notification'];
    _phone = json['phone'];
    _email = json['email'];
    _type = json['type'];
    _user_code = json['user_code'];
    _user_code_status = json['user_code_status'];
    _isActive = json['is_active'];
    _isVerifiedId = json['is_verified_id'];
    _profile =
        json['profile'] != null ? Profile.fromJson(json['profile']) : null;
    _createdAt = json['created_at'];
  }
  num? _id;
  String? _phone;
  String? _email;
  num? _number_of_notification;
  String? _type;
  var _user_code;
  var _user_code_status;
  num? _isActive;
  num? _isVerifiedId;
  Profile? _profile;
  String? _createdAt;
  Data copyWith(
          {num? id,
          num? number_of_notification,
          String? phone,
          String? email,
          String? type,
          num? isActive,
          num? isVerifiedId,
          Profile? profile,
          String? createdAt,
          String? user_code_status,
          var user_code}) =>
      Data(
        id: id ?? _id,
        number_of_notification:
            number_of_notification ?? _number_of_notification,
        phone: phone ?? _phone,
        email: email ?? _email,
        type: type ?? _type,
        user_code: user_code ?? _user_code,
        isActive: isActive ?? _isActive,
        isVerifiedId: isVerifiedId ?? _isVerifiedId,
        profile: profile ?? _profile,
        user_code_status: user_code_status ?? _user_code_status,
        createdAt: createdAt ?? _createdAt,
      );
  num? get id => _id;
  num? get number_of_notification => _number_of_notification;
  String? get phone => _phone;
  String? get email => _email;
  String? get type => _type;
  get user_code => _user_code;
  get user_code_status => _user_code_status;
  num? get isActive => _isActive;
  num? get isVerifiedId => _isVerifiedId;
  Profile? get profile => _profile;
  String? get createdAt => _createdAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['phone'] = _phone;
    map['email'] = _email;
    map['user_code_status'] = _user_code_status;
    map['user_code'] = _user_code;
    map['number_of_notification'] = _number_of_notification;
    map['type'] = _type;
    map['is_active'] = _isActive;
    map['is_verified_id'] = _isVerifiedId;
    if (_profile != null) {
      map['profile'] = _profile!.toJson();
    }
    map['created_at'] = _createdAt;
    return map;
  }
}

class Profile {
  Profile({
    String? firstName,
    String? lastName,
    String? national_id,
    String? vehicle_type,
    String? license_image,
    String? work_place,
    String? vendor_name,
    dynamic profileImage,
    String? vehicle_plate,
    String? car_image,
    String? city,
    String? area,
  }) {
    _firstName = firstName;
    _lastName = lastName;
    _car_image = car_image;
    _work_place = work_place;
    _vehicle_type = vehicle_type;
    _profileImage = profileImage;
    _city = city;
    _national_id = national_id;
    _vendor_name = vendor_name;
    _vehicle_plate = vehicle_plate;
    _area = area;
  }

  Profile.fromJson(dynamic json) {
    _firstName = json['first_name'];
    _lastName = json['last_name'];
    _profileImage = json['profile_image'];
    _license_image = json['license_image'];
    _work_place = json['work_place'];
    _city = json['city'];
    _national_id = json['national_id'];
    _vendor_name = json['vendor_name'];
    _car_image = json['car_image'];
    _vehicle_plate = json['vehicle_plate'];
    _vehicle_type = json['vehicle_type'];
    _area = json['area'];
  }
  String? _firstName;
  String? _lastName;
  String? _national_id;
  String? _vehicle_type;
  String? _work_place;
  String? _license_image;
  String? _vehicle_plate;
  String? _car_image;
  String? _vendor_name;
  dynamic _profileImage;
  String? _city;
  String? _area;
  Profile copyWith({
    String? firstName,
    String? lastName,
    String? work_place,
    String? license_image,
    String? vehicle_type,
    String? vehicle_plate,
    String? car_image,
    String? vendor_name,
    String? national_id,
    dynamic profileImage,
    String? city,
    String? area,
  }) =>
      Profile(
        firstName: firstName ?? _firstName,
        lastName: lastName ?? _lastName,
        national_id: national_id ?? _national_id,
        work_place: work_place ?? _work_place,
        license_image: license_image ?? _license_image,
        vehicle_type: vehicle_type ?? _vehicle_type,
        profileImage: profileImage ?? _profileImage,
        car_image: car_image ?? _car_image,
        vendor_name: vendor_name ?? _vendor_name,
        city: city ?? _city,
        vehicle_plate: vehicle_plate ?? _vehicle_plate,
        area: area ?? _area,
      );
  String? get firstName => _firstName;
  String? get national_id => _national_id;
  String? get lastName => _lastName;
  String? get work_place => _work_place;
  String? get license_image => _license_image;
  String? get vehicle_type => _vehicle_type;
  String? get car_image => _car_image;
  dynamic get profileImage => _profileImage;
  String? get city => _city;
  String? get vendor_name => _vendor_name;
  String? get vehicle_plate => _vehicle_plate;
  String? get area => _area;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['first_name'] = _firstName;
    map['last_name'] = _lastName;
    map['profile_image'] = _profileImage;
    map['license_image'] = _license_image;
    map['vendor_name'] = _vendor_name;
    map['work_place'] = _work_place;
    map['city'] = _city;
    map['national_id'] = _national_id;
    map['car_image'] = _car_image;
    map['vehicle_type'] = _vehicle_type;
    map['vehicle_plate'] = _vehicle_plate;
    map['area'] = _area;
    return map;
  }
}
