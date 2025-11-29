import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:gap/gap.dart';
import 'package:isar/isar.dart';
import '../controllers/order_controller.dart';
import '../models/order_model.dart';

class HomeScreen extends StatelessWidget {
  final OrderController controller = Get.put(OrderController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F5F5), // Light Grey Background
      appBar: AppBar(
        title: Text("Record Manager", style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
        centerTitle: false,
        elevation: 0,
        backgroundColor: Colors.white,
        actions: [
          IconButton(icon: Icon(Icons.picture_as_pdf, color: Colors.red), onPressed: controller.exportPdf, tooltip: 'PDF'),
          IconButton(icon: Icon(Icons.table_view, color: Colors.green), onPressed: controller.exportExcel, tooltip: 'Excel'),
          PopupMenuButton(
            icon: Icon(Icons.settings),
            itemBuilder: (context) => [
              PopupMenuItem(value: 'backup', child: Text("Backup Data")),
              PopupMenuItem(value: 'restore', child: Text("Restore Data")),
            ],
            onSelected: (value) {
              if (value == 'backup') controller.backupData();
              if (value == 'restore') controller.restoreData();
            },
          )
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showOrderDialog(context, null),
        label: Text("New Order", style: TextStyle(fontSize: 16,color: Colors.white)),
        icon: Icon(Icons.add,color: Colors.white,),
        backgroundColor: Colors.blueAccent,
      ),
      body: Row(
        children: [
          // Left Sidebar (Summary & Filters) - Takes 25% width on landscape
          Container(
            width: 280,
            color: Colors.white,
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSummaryCard(),
                Gap(20),
                Text("Filters", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
                Gap(10),
                TextField(
                  decoration: InputDecoration(
                      prefixIcon: Icon(Icons.search),
                      hintText: "Search Table / Items",
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                      filled: true,
                      fillColor: Colors.grey.shade50
                  ),
                  onChanged: (val) {
                    controller.searchQuery.value = val;
                    controller.applyFilters();
                  },
                ),
                Gap(15),
                Text("Payment Type", style: TextStyle(color: Colors.grey)),
                Obx(() => DropdownButtonFormField<String>(
                  value: controller.selectedPaymentFilter.value,
                  decoration: InputDecoration(border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
                  items: ['All', 'Cash', 'UPI', 'Card', 'Pending'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                  onChanged: (val) {
                    controller.selectedPaymentFilter.value = val!;
                    controller.applyFilters();
                  },
                )),
              ],
            ),
          ),

          // Right Side (Data Table)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Card(
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Column(
                  children: [
                    // Header Row
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                      decoration: BoxDecoration(
                          color: Colors.blue.shade50,
                          borderRadius: BorderRadius.vertical(top: Radius.circular(16))
                      ),
                      child: Row(
                        children: [
                          Expanded(flex: 1, child: Text("Table", style: _headerStyle)),
                          Expanded(flex: 3, child: Text("Items", style: _headerStyle)),
                          Expanded(flex: 1, child: Text("Total", style: _headerStyle)),
                          Expanded(flex: 1, child: Text("Payment", style: _headerStyle)),
                          Expanded(flex: 1, child: Text("Date", style: _headerStyle)),
                          SizedBox(width: 100, child: Text("Actions", style: _headerStyle)),
                        ],
                      ),
                    ),
                    // List
                    Expanded(
                      child: Obx(() {
                        if (controller.filteredOrders.isEmpty) {
                          return Center(child: Text("No Orders Found"));
                        }
                        return ListView.separated(
                          itemCount: controller.filteredOrders.length,
                          separatorBuilder: (_, __) => Divider(height: 1),
                          itemBuilder: (context, index) {
                            final order = controller.filteredOrders[index];
                            return Container(
                              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                              child: Row(
                                children: [
                                  Expanded(flex: 1, child: Text(order.tableNumber, style: _rowStyle.copyWith(fontWeight: FontWeight.bold))),
                                  Expanded(flex: 3, child: Text(order.items, style: _rowStyle, maxLines: 2, overflow: TextOverflow.ellipsis)),
                                  Expanded(flex: 1, child: Text("₹ ${order.totalBill.toStringAsFixed(2)}", style: _rowStyle.copyWith(color: Colors.green[700], fontWeight: FontWeight.bold))),
                                  Expanded(flex: 1, child: Chip(label: Text(order.paymentType, style: TextStyle(fontSize: 12)), backgroundColor: _getColor(order.paymentType).withOpacity(0.2))),
                                  Expanded(flex: 1, child: Text(DateFormat('MMM dd, HH:mm').format(order.orderDate), style: _rowStyle)),
                                  SizedBox(width: 100, child: Row(
                                    children: [
                                      IconButton(icon: Icon(Icons.edit, color: Colors.blue), onPressed: () => _showOrderDialog(context, order)),
                                      IconButton(icon: Icon(Icons.delete, color: Colors.red), onPressed: () => _confirmDelete(order.id)),
                                    ],
                                  )),
                                ],
                              ),
                            );
                          },
                        );
                      }),
                    ),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  // Styles
  final TextStyle _headerStyle = GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.grey[800]);
  final TextStyle _rowStyle = GoogleFonts.poppins(fontSize: 14, color: Colors.black87);

  Color _getColor(String type) {
    switch (type) {
      case 'Cash': return Colors.green;
      case 'Card': return Colors.purple;
      case 'UPI': return Colors.blue;
      case 'Pending': return Colors.orange;
      default: return Colors.grey;
    }
  }

  Widget _buildSummaryCard() {
    return Obx(() => Container(
      width: double.infinity,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
          gradient: LinearGradient(colors: [Colors.blueAccent, Colors.blue.shade700]),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.blue.withOpacity(0.3), blurRadius: 10, offset: Offset(0, 5))]
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Total Revenue", style: TextStyle(color: Colors.white70, fontSize: 14)),
          SizedBox(height: 5),
          Text("₹ ${controller.totalRevenue.toStringAsFixed(2)}", style: GoogleFonts.poppins(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
          SizedBox(height: 5),
          Text("${controller.filteredOrders.length} Orders", style: TextStyle(color: Colors.white70, fontSize: 14)),
        ],
      ),
    ));
  }

  // --- Dialogs ---

  void _showOrderDialog(BuildContext context, OrderEntry? existingOrder) {
    final _tableController = TextEditingController(text: existingOrder?.tableNumber ?? '');
    final _itemsController = TextEditingController(text: existingOrder?.items ?? '');
    final _billController = TextEditingController(text: existingOrder?.totalBill.toString() ?? '');
    String _paymentType = existingOrder?.paymentType ?? 'Cash';

    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          width: 500, // Fixed width for tablet dialog
          padding: EdgeInsets.all(30),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(existingOrder == null ? "New Order" : "Edit Order", style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold)),
                Gap(20),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _tableController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                            labelText: "Table Number",
                            border: OutlineInputBorder()
                        ),
                      ),
                    ),
                    Gap(15),
                    Expanded(
                      child: TextField(
                        controller: _billController,
                        keyboardType: TextInputType.numberWithOptions(decimal: true),
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
                        ],
                        decoration: InputDecoration(labelText: "Total Bill", border: OutlineInputBorder(), prefixText: "₹ "),
                      ),
                    ),
                  ],
                ),
                Gap(15),
                TextField(
                  controller: _itemsController,
                  maxLines: 4,
                  decoration: InputDecoration(labelText: "Order Items (e.g. 2x Burger, 1x Coke)", border: OutlineInputBorder()),
                ),
                Gap(15),
                DropdownButtonFormField<String>(
                  value: _paymentType,
                  decoration: InputDecoration(labelText: "Payment Type", border: OutlineInputBorder()),
                  items: ['Cash', 'UPI', 'Card', 'Pending'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                  onChanged: (val) => _paymentType = val!,
                ),
                Gap(30),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent),
                    child: Text("Save Order", style: TextStyle(fontSize: 18, color: Colors.white)),
                    onPressed: () {
                      if (_tableController.text.trim().isEmpty ) {
                        Get.snackbar("Invalid Input", "Please fill required fields");
                        return;
                      }

                      final order = OrderEntry()
                        ..id = existingOrder?.id ?? Isar.autoIncrement // Maintain ID for edit
                        ..tableNumber = _tableController.text
                        ..items = _itemsController.text
                        ..totalBill = double.tryParse(_billController.text) ?? 0.0
                        ..paymentType = _paymentType
                        ..orderDate = existingOrder?.orderDate ?? DateTime.now();

                      controller.addOrUpdateOrder(order);
                    },
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _confirmDelete(int id) {
    Get.defaultDialog(
      title: "Delete Order",
      middleText: "Are you sure you want to delete this order? This cannot be undone.",
      textConfirm: "Delete",
      confirmTextColor: Colors.white,
      onConfirm: () {
        controller.deleteOrder(id);
        Get.back();
      },
      textCancel: "Cancel",
    );
  }
}