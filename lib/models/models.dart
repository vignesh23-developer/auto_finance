// lib/models/models.dart
class Vehicle {
  int id;
  String type, brand, model, fuel, ownerType, tyreStat, rcType, noc, insurance, challan;
  String sellerName, sellerPhone;
  String? buyerName, buyerPhone, soldDate, payType, payStatus, nocBank;
  int year;
  double km, buyPrice, sellPrice;
  double? challanAmt;
  String status; // Available / Sold
  String addedDate;
  List<String> photos;
  bool insuranceDoc;

  Vehicle({
    required this.id, required this.type, required this.brand, required this.model,
    required this.year, required this.fuel, required this.km,
    required this.buyPrice, required this.sellPrice,
    required this.ownerType, required this.tyreStat, required this.rcType,
    required this.noc, required this.insurance, required this.challan,
    this.challanAmt, this.nocBank,
    required this.sellerName, required this.sellerPhone,
    this.buyerName, this.buyerPhone, this.soldDate, this.payType, this.payStatus,
    required this.status, required this.addedDate,
    this.photos = const [], this.insuranceDoc = false,
  });

  double get profit => sellPrice - buyPrice;

  Map<String, dynamic> toMap() => {
    'id': id, 'type': type, 'brand': brand, 'model': model, 'year': year,
    'fuel': fuel, 'km': km, 'buyPrice': buyPrice, 'sellPrice': sellPrice,
    'ownerType': ownerType, 'tyreStat': tyreStat, 'rcType': rcType,
    'noc': noc, 'insurance': insurance, 'challan': challan,
    'challanAmt': challanAmt, 'nocBank': nocBank,
    'sellerName': sellerName, 'sellerPhone': sellerPhone,
    'buyerName': buyerName, 'buyerPhone': buyerPhone,
    'soldDate': soldDate, 'payType': payType, 'payStatus': payStatus,
    'status': status, 'addedDate': addedDate,
  };
}

class Customer {
  int id;
  String name, mobile, address, type, addedDate;

  Customer({required this.id, required this.name, required this.mobile,
    required this.address, required this.type, required this.addedDate});
}

class Expense {
  int id;
  String category, date, type;
  double amount;
  String? note, vehicleRef;
  int? vehicleId;

  Expense({required this.id, required this.category, required this.amount,
    required this.date, required this.type, this.note, this.vehicleId, this.vehicleRef});
}

class Employee {
  int id;
  String name, role, mobile;
  double salary;
  bool active;

  Employee({required this.id, required this.name, required this.role,
    required this.mobile, required this.salary, this.active = true});
}

class AppUser {
  String name, role, mobile, company, address, gst, email;
  AppUser({required this.name, required this.role, required this.mobile,
    required this.company, required this.address, required this.gst, required this.email});
}
