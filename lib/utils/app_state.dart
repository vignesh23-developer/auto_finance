import '../models/models.dart';
import 'package:flutter/material.dart';
// lib/utils/app_state.dart

class AppState extends ChangeNotifier {
  AppUser user = AppUser(
    name: 'Raj Kumar', role: 'Admin', mobile: '9876543210',
    company: 'Raj Auto Consultancy', address: '123 Main St, Chennai',
    gst: '22AAAAA0000A1Z5', email: 'raj@rajauto.com',
  );

  List<Vehicle> vehicles = [
    Vehicle(id: 1, type: 'Four Wheeler', brand: 'Maruti Suzuki', model: 'Swift', year: 2020,
      fuel: 'Petrol', km: 45000, buyPrice: 450000, sellPrice: 520000, ownerType: 'Second',
      tyreStat: 'Good', rcType: 'Card', noc: 'Yes', insurance: 'Yes', challan: 'No',
      sellerName: 'Ramesh K', sellerPhone: '9876500001', status: 'Available',
      addedDate: '2024-01-10'),
    Vehicle(id: 2, type: 'Two Wheeler', brand: 'Hero', model: 'Splendor Plus', year: 2021,
      fuel: 'Petrol', km: 22000, buyPrice: 55000, sellPrice: 68000, ownerType: 'Single',
      tyreStat: 'Very Good', rcType: 'Card', noc: 'Yes', insurance: 'Yes', challan: 'No',
      sellerName: 'Suresh M', sellerPhone: '9876500002', status: 'Available',
      addedDate: '2024-02-05'),
    Vehicle(id: 3, type: 'Four Wheeler', brand: 'Hyundai', model: 'i20', year: 2019,
      fuel: 'Diesel', km: 62000, buyPrice: 580000, sellPrice: 650000, ownerType: 'Third',
      tyreStat: 'Medium', rcType: 'Paper', noc: 'No', insurance: 'No', challan: 'Yes',
      challanAmt: 2500, nocBank: 'SBI Bank',
      sellerName: 'Arun T', sellerPhone: '9876500004',
      buyerName: 'Priya R', buyerPhone: '9876500003',
      soldDate: '2024-03-01', payType: 'Cash', payStatus: 'Paid',
      status: 'Sold', addedDate: '2024-01-20'),
  ];

  List<Customer> customers = [
    Customer(id: 1, name: 'Priya Rajan', mobile: '9876500003', address: '45 Park Ave, Chennai', type: 'Buyer', addedDate: '2024-03-01'),
    Customer(id: 2, name: 'Ramesh Kumar', mobile: '9876500001', address: '12 Gandhi St, Madurai', type: 'Seller', addedDate: '2024-01-10'),
  ];

  List<Expense> expenses = [
    Expense(id: 1, category: 'Shop Rent', amount: 15000, date: '2024-03-01', type: 'Shop', note: 'March rent'),
    Expense(id: 2, category: 'Vehicle Transport', amount: 3500, date: '2024-01-10', type: 'Vehicle', vehicleId: 1, note: 'Transport for Swift'),
  ];

  List<Employee> employees = [
    Employee(id: 1, name: 'Raj Kumar', role: 'Admin', mobile: '9876543210', salary: 25000),
    Employee(id: 2, name: 'Sundar V', role: 'Staff', mobile: '9876543211', salary: 18000),
  ];

  // Computed
  List<Vehicle> get availableVehicles => vehicles.where((v) => v.status == 'Available').toList();
  List<Vehicle> get soldVehicles => vehicles.where((v) => v.status == 'Sold').toList();
  double get totalRevenue => soldVehicles.fold(0, (s, v) => s + v.sellPrice);
  double get totalBuyCost => vehicles.fold(0, (s, v) => s + v.buyPrice);
  double get totalExpenses => expenses.fold(0, (s, e) => s + e.amount);
  // double get netProfit => soldVehicles.fold(0, (s, v) => s + v.profit) - totalExpenses;

  void addVehicle(Vehicle v) {
    vehicles = [...vehicles, v];
    notifyListeners();
  }

  void updateVehicle(Vehicle v) {
    vehicles = vehicles.map((x) => x.id == v.id ? v : x).toList();
    notifyListeners();
  }

  void sellVehicle(int id, String buyerName, String buyerPhone, double sellPrice,
    String payType, String payStatus, String soldDate) {
    vehicles = vehicles.map((v) {
      if (v.id == id) {
        v.status = 'Sold';
        v.buyerName = buyerName;
        v.buyerPhone = buyerPhone;
        v.sellPrice = sellPrice;
        v.payType = payType;
        v.payStatus = payStatus;
        v.soldDate = soldDate;
      }
      return v;
    }).toList();
    notifyListeners();
  }

  void addCustomer(Customer c) {
    customers = [...customers, c];
    notifyListeners();
  }

  void addExpense(Expense e) {
    expenses = [...expenses, e];
    notifyListeners();
  }

  void addEmployee(Employee e) {
    employees = [...employees, e];
    notifyListeners();
  }

  void updateUser(AppUser u) {
    user = u;
    notifyListeners();
  }
}
