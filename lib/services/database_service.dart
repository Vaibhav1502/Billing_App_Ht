import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import '../models/order_model.dart';
import 'dart:io';

class DatabaseService {
  late Isar isar;

  Future<void> init() async {
    final dir = await getApplicationDocumentsDirectory();
    isar = await Isar.open(
      [OrderEntrySchema],
      directory: dir.path,
    );
  }

  // CRUD Operations
  Future<List<OrderEntry>> getAllOrders() async {
    return await isar.orderEntrys.where().sortByOrderDateDesc().findAll();
  }

  Future<void> addOrder(OrderEntry order) async {
    await isar.writeTxn(() async {
      await isar.orderEntrys.put(order);
    });
  }

  Future<void> updateOrder(OrderEntry order) async {
    await isar.writeTxn(() async {
      await isar.orderEntrys.put(order);
    });
  }

  Future<void> deleteOrder(int id) async {
    await isar.writeTxn(() async {
      await isar.orderEntrys.delete(id);
    });
  }

  // Backup & Restore helpers
  Future<void> clearAll() async {
    await isar.writeTxn(() async {
      await isar.orderEntrys.clear();
    });
  }
}