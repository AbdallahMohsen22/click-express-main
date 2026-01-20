class ReportsModel {
  ReportsModel({
    var status,
    String? msg,
    Data? data,
  }) {
    _status = status;
    _msg = msg;
    _data = data;
  }

  ReportsModel.fromJson(dynamic json) {
    _status = json['status'];
    _msg = json['msg'];
    _data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
  var _status;
  String? _msg;
  Data? _data;
  ReportsModel copyWith({
    var status,
    String? msg,
    Data? data,
  }) =>
      ReportsModel(
        status: status ?? _status,
        msg: msg ?? _msg,
        data: data ?? _data,
      );
  get status => _status;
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
    var completedOrders,
    dynamic lastOrderDeliveredDate,
    var canceledOrders,
    var pendingOrders,
    var reviewsCount,
    var driversRating,
    String? tip,
    Driver? driver,
    Earnings? earnings,
    CompletedRides? completedRides,
  }) {
    _completedOrders = completedOrders;
    _lastOrderDeliveredDate = lastOrderDeliveredDate;
    _canceledOrders = canceledOrders;
    _pendingOrders = pendingOrders;
    _reviewsCount = reviewsCount;
    _driversRating = driversRating;
    _tip = tip;
    _driver = driver;
    _earnings = earnings;
    _completedRides = completedRides;
  }

  Data.fromJson(dynamic json) {
    _completedOrders = json['completed_orders'];
    _lastOrderDeliveredDate = json['last_order_deliveredDate'];
    _canceledOrders = json['canceled_orders'];
    _pendingOrders = json['pending_orders'];
    _reviewsCount = json['reviews_count'];
    _driversRating = json['drivers_rating'];
    _tip = json['tip'];
    _driver = json['driver'] != null ? Driver.fromJson(json['driver']) : null;
    _earnings =
        json['earnings'] != null ? Earnings.fromJson(json['earnings']) : null;
    _completedRides = json['completed_rides'] != null
        ? CompletedRides.fromJson(json['completed_rides'])
        : null;
  }
  var _completedOrders;
  dynamic _lastOrderDeliveredDate;
  var _canceledOrders;
  var _pendingOrders;
  var _reviewsCount;
  var _driversRating;
  String? _tip;
  Driver? _driver;
  Earnings? _earnings;
  CompletedRides? _completedRides;
  Data copyWith({
    var completedOrders,
    dynamic lastOrderDeliveredDate,
    var canceledOrders,
    var pendingOrders,
    var reviewsCount,
    var driversRating,
    String? tip,
    Driver? driver,
    Earnings? earnings,
    CompletedRides? completedRides,
  }) =>
      Data(
        completedOrders: completedOrders ?? _completedOrders,
        lastOrderDeliveredDate:
            lastOrderDeliveredDate ?? _lastOrderDeliveredDate,
        canceledOrders: canceledOrders ?? _canceledOrders,
        pendingOrders: pendingOrders ?? _pendingOrders,
        reviewsCount: reviewsCount ?? _reviewsCount,
        driversRating: driversRating ?? _driversRating,
        tip: tip ?? _tip,
        driver: driver ?? _driver,
        earnings: earnings ?? _earnings,
        completedRides: completedRides ?? _completedRides,
      );
  get completedOrders => _completedOrders;
  dynamic get lastOrderDeliveredDate => _lastOrderDeliveredDate;
  get canceledOrders => _canceledOrders;
  get pendingOrders => _pendingOrders;
  get reviewsCount => _reviewsCount;
  get driversRating => _driversRating;
  String? get tip => _tip;
  Driver? get driver => _driver;
  Earnings? get earnings => _earnings;
  CompletedRides? get completedRides => _completedRides;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['completed_orders'] = _completedOrders;
    map['last_order_deliveredDate'] = _lastOrderDeliveredDate;
    map['canceled_orders'] = _canceledOrders;
    map['pending_orders'] = _pendingOrders;
    map['reviews_count'] = _reviewsCount;
    map['drivers_rating'] = _driversRating;
    map['tip'] = _tip;
    if (_driver != null) {
      map['driver'] = _driver!.toJson();
    }
    if (_earnings != null) {
      map['earnings'] = _earnings!.toJson();
    }
    if (_completedRides != null) {
      map['completed_rides'] = _completedRides!.toJson();
    }
    return map;
  }
}

class CompletedRides {
  CompletedRides({
    var today,
    var thisWeek,
    var thisMonth,
  }) {
    _today = today;
    _thisWeek = thisWeek;
    _thisMonth = thisMonth;
  }

  CompletedRides.fromJson(dynamic json) {
    _today = json['today'];
    _thisWeek = json['this_week'];
    _thisMonth = json['this_month'];
  }
  var _today;
  var _thisWeek;
  var _thisMonth;
  CompletedRides copyWith({
    var today,
    var thisWeek,
    var thisMonth,
  }) =>
      CompletedRides(
        today: today ?? _today,
        thisWeek: thisWeek ?? _thisWeek,
        thisMonth: thisMonth ?? _thisMonth,
      );
  get today => _today;
  get thisWeek => _thisWeek;
  get thisMonth => _thisMonth;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['today'] = _today;
    map['this_week'] = _thisWeek;
    map['this_month'] = _thisMonth;
    return map;
  }
}

class Earnings {
  Earnings({
    var today,
    var thisWeek,
    var thisMonth,
  }) {
    _today = today;
    _thisWeek = thisWeek;
    _thisMonth = thisMonth;
  }

  Earnings.fromJson(dynamic json) {
    _today = json['today'];
    _thisWeek = json['this_week'];
    _thisMonth = json['this_month'];
  }
  var _today;
  var _thisWeek;
  var _thisMonth;
  Earnings copyWith({
    var today,
    var thisWeek,
    var thisMonth,
  }) =>
      Earnings(
        today: today ?? _today,
        thisWeek: thisWeek ?? _thisWeek,
        thisMonth: thisMonth ?? _thisMonth,
      );
  get today => _today;
  get thisWeek => _thisWeek;
  get thisMonth => _thisMonth;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['today'] = _today;
    map['this_week'] = _thisWeek;
    map['this_month'] = _thisMonth;
    return map;
  }
}

class Driver {
  Driver({
    var totalRides,
    var averageRating,
    var totalEarnings,
  }) {
    _totalRides = totalRides;
    _averageRating = averageRating;
    _totalEarnings = totalEarnings;
  }

  Driver.fromJson(dynamic json) {
    _totalRides = json['total_rides'];
    _averageRating = json['average_rating'];
    _totalEarnings = json['total_earnings'];
  }
  var _totalRides;
  var _averageRating;
  var _totalEarnings;
  Driver copyWith({
    var totalRides,
    var averageRating,
    var totalEarnings,
  }) =>
      Driver(
        totalRides: totalRides ?? _totalRides,
        averageRating: averageRating ?? _averageRating,
        totalEarnings: totalEarnings ?? _totalEarnings,
      );
  get totalRides => _totalRides;
  get averageRating => _averageRating;
  get totalEarnings => _totalEarnings;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['total_rides'] = _totalRides;
    map['average_rating'] = _averageRating;
    map['total_earnings'] = _totalEarnings;
    return map;
  }
}
