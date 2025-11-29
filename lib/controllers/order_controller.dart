import 'package:get/get.dart';
import '../models/order_model.dart';
import '../services/database_service.dart';
import '../services/export_service.dart';

class OrderController extends GetxController {
  final DatabaseService _db = DatabaseService();
  final ExportService _export = ExportService();

  var allOrders = <OrderEntry>[].obs; // Source of truth
  var filteredOrders = <OrderEntry>[].obs; // Displayed list

  var searchQuery = ''.obs;
  var selectedPaymentFilter = 'All'.obs;

  @override
  void onInit() async {
    super.onInit();
    await _db.init();
    loadOrders();
  }

  void loadOrders() async {
    var list = await _db.getAllOrders();
    allOrders.assignAll(list);
    applyFilters();
  }

  void addOrUpdateOrder(OrderEntry order) async {
    if (order.id == 0) { // Isar auto-increment IDs are > 0 usually, 0 implies new if strictly handled
      await _db.addOrder(order);
    } else {
      await _db.updateOrder(order);
    }
    loadOrders();
    Get.back(); // Close dialog
    Get.snackbar("Success", "Order saved successfully", snackPosition: SnackPosition.BOTTOM);
  }

  void deleteOrder(int id) async {
    await _db.deleteOrder(id);
    loadOrders();
  }

  void applyFilters() {
    List<OrderEntry> temp = allOrders;

    // Filter by Search (Table or Items)
    if (searchQuery.value.isNotEmpty) {
      temp = temp.where((o) =>
      o.tableNumber.contains(searchQuery.value) ||
          o.items.toLowerCase().contains(searchQuery.value.toLowerCase())
      ).toList();
    }

    // Filter by Payment
    if (selectedPaymentFilter.value != 'All') {
      temp = temp.where((o) => o.paymentType == selectedPaymentFilter.value).toList();
    }

    filteredOrders.assignAll(temp);
  }

  // --- Export & Backup ---

  void exportExcel() async {
    String? path = await _export.exportToExcel(filteredOrders);
    if(path != null) Get.snackbar("Exported", "Saved to $path");
  }

  void exportPdf() async {
    await _export.exportToPdf(filteredOrders);
  }

  void backupData() async {
    String? path = await _export.createBackup(allOrders);
    if(path != null) Get.snackbar("Backup Created", "Saved to $path");
  }

  void restoreData() async {
    try {
      List<OrderEntry>? restored = await _export.restoreBackup();
      if (restored != null) {
        await _db.clearAll();
        for (var item in restored) {
          await _db.addOrder(item);
        }
        loadOrders();
        Get.snackbar("Restored", "Database restored successfully");
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to restore backup");
    }
  }

  double get totalRevenue => filteredOrders.fold(0, (sum, item) => sum + item.totalBill);
}