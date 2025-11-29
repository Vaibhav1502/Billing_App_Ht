import 'dart:convert';
import 'dart:io';
import 'package:excel/excel.dart';
import 'package:file_picker/file_picker.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:permission_handler/permission_handler.dart';
import '../models/order_model.dart';

class ExportService {

  // 1. Export to Excel (FIXED)
  Future<String?> exportToExcel(List<OrderEntry> data) async {
    var excel = Excel.createExcel();
    Sheet sheetObject = excel['Sheet1'];

    // Headers: Must wrap strings in TextCellValue
    sheetObject.appendRow([
      TextCellValue('Date'),
      TextCellValue('Table'),
      TextCellValue('Items'),
      TextCellValue('Payment'),
      TextCellValue('Total')
    ]);

    for (var order in data) {
      sheetObject.appendRow([
        TextCellValue(DateFormat('yyyy-MM-dd HH:mm').format(order.orderDate)),
        TextCellValue(order.tableNumber),
        TextCellValue(order.items),
        TextCellValue(order.paymentType),
        DoubleCellValue(order.totalBill), // Use DoubleCellValue for numbers
      ]);
    }

    // Save to Downloads
    return await _saveFile("Orders_Export.xlsx", excel.encode()!);
  }

  // 2. Export to PDF
  Future<void> exportToPdf(List<OrderEntry> data) async {
    final doc = pw.Document();

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4.landscape,
        build: (context) => [
          pw.Header(level: 0, child: pw.Text("Order Report")),
          pw.Table.fromTextArray(
            headers: ['Date', 'Table', 'Items', 'Payment', 'Amount'],
            data: data.map((e) => [
              DateFormat('yyyy-MM-dd HH:mm').format(e.orderDate),
              e.tableNumber,
              e.items,
              e.paymentType,
              e.totalBill.toStringAsFixed(2)
            ]).toList(),
            headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold),
            headerDecoration: const pw.BoxDecoration(color: PdfColors.grey300),
          ),
          pw.SizedBox(height: 20),
          pw.Align(
              alignment: pw.Alignment.centerRight,
              child: pw.Text("Total Revenue: ${data.fold(0.0, (sum, item) => sum + item.totalBill).toStringAsFixed(2)}",
                  style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 18))
          )
        ],
      ),
    );

    await Printing.layoutPdf(onLayout: (format) async => doc.save());
  }

  // 3. Backup (JSON)
  Future<String?> createBackup(List<OrderEntry> data) async {
    List<Map<String, dynamic>> jsonList = data.map((e) => e.toJson()).toList();
    String jsonString = jsonEncode(jsonList);
    String fileName = "backup_${DateFormat('yyyyMMdd_HHmm').format(DateTime.now())}.json";

    return await _saveFile(fileName, utf8.encode(jsonString));
  }

  // 4. Restore (JSON)
  Future<List<OrderEntry>?> restoreBackup() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['json'],
    );

    if (result != null) {
      File file = File(result.files.single.path!);
      String content = await file.readAsString();
      List<dynamic> jsonList = jsonDecode(content);
      return jsonList.map((e) => OrderEntry.fromJson(e)).toList();
    }
    return null;
  }

  // Helper to save to public storage
  Future<String?> _saveFile(String fileName, List<int> bytes) async {
    if (Platform.isAndroid) {
      // Simple permissions check
      await Permission.storage.request();
      await Permission.manageExternalStorage.request();
    }

    try {
      // Targeting the Downloads folder ensures data survives uninstall
      Directory? directory = await getExternalStorageDirectory();
      String newPath = "";
      List<String> paths = directory!.path.split("/");
      for (int x = 1; x < paths.length; x++) {
        String folder = paths[x];
        if (folder != "Android") {
          newPath += "/$folder";
        } else {
          break;
        }
      }
      newPath = "$newPath/Download";
      directory = Directory(newPath);

      File saveFile = File("${directory.path}/$fileName");
      await saveFile.writeAsBytes(bytes);
      return saveFile.path;
    } catch (e) {
      print("Error saving file: $e");
      return null;
    }
  }
}