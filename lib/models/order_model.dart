import 'package:isar/isar.dart';

part 'order_model.g.dart'; // Generated file

@collection
class OrderEntry {
  // 1. ADD THIS EXPLICIT CONSTRUCTOR
  OrderEntry();

  Id id = Isar.autoIncrement;

  @Index(type: IndexType.value)
  late String tableNumber;

  late String items; // Multi-line text

  late double totalBill;

  @Index()
  late String paymentType; // Cash, UPI, Card, Pending

  late DateTime orderDate;

  // Helper for JSON serialization (for backup)
  Map<String, dynamic> toJson() => {
    'id': id,
    'tableNumber': tableNumber,
    'items': items,
    'totalBill': totalBill,
    'paymentType': paymentType,
    'orderDate': orderDate.toIso8601String(),
  };

  // Helper for JSON deserialization (for restore)
  factory OrderEntry.fromJson(Map<String, dynamic> json) {
    // This calls the empty constructor defined above
    final order = OrderEntry()
      ..tableNumber = json['tableNumber']
      ..items = json['items']
      ..totalBill = (json['totalBill'] as num).toDouble()
      ..paymentType = json['paymentType']
      ..orderDate = DateTime.parse(json['orderDate']);
    return order;
  }
}