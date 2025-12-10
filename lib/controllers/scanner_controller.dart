import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import 'package:hive/hive.dart';


class ScanResult {
  final String content;
  final DateTime timestamp;
  final String type;
  
  ScanResult({
    required this.content,
    required this.timestamp,
    required this.type,
  });
  
  Map<String, dynamic> toMap() {
    return {
      'content': content,
      'timestamp': timestamp.toIso8601String(),
      'type': type,
    };
  }
  
  factory ScanResult.fromMap(Map<String, dynamic> map) {
    return ScanResult(
      content: map['content'],
      timestamp: DateTime.parse(map['timestamp']),
      type: map['type'],
    );
  }
}

class ScannerController extends GetxController {
  final MobileScannerController cameraController = MobileScannerController(
    detectionSpeed: DetectionSpeed.normal,
    facing: CameraFacing.back,
    torchEnabled: false,
  );
  
  final RxList<ScanResult> scanHistory = <ScanResult>[].obs;
  final RxInt todayScans = 0.obs;
  late Box scanBox; // Generic box
  
  @override
  void onInit() {
    super.onInit();
    scanBox = Hive.box('scans');
    loadHistory();
    calculateTodayScans();
  }
  
  void loadHistory() {
    final items = <ScanResult>[];
    for (var i = 0; i < scanBox.length; i++) {
      final map = scanBox.getAt(i) as Map<String, dynamic>;
      items.add(ScanResult.fromMap(map));
    }
    // Sort by timestamp (newest first)
    items.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    scanHistory.assignAll(items);
  }
  
  void calculateTodayScans() {
    final now = DateTime.now();
    todayScans.value = scanHistory
        .where((scan) => 
            scan.timestamp.year == now.year &&
            scan.timestamp.month == now.month &&
            scan.timestamp.day == now.day)
        .length;
  }
  
  void onDetect(BarcodeCapture capture) {
    final List<Barcode> barcodes = capture.barcodes;
    
    for (final barcode in barcodes) {
      if (barcode.rawValue != null) {
        _processBarcode(barcode.rawValue!);
        break;
      }
    }
  }
  
  void _processBarcode(String value) {
    final result = ScanResult(
      content: value,
      timestamp: DateTime.now(),
      type: _getType(value),
    );
    
    // Store as Map
    scanBox.add(result.toMap());
    
    // Update local list
    scanHistory.insert(0, result);
    calculateTodayScans();
    
    Get.back();
    Get.toNamed('/result', arguments: result);
  }
  
  String _getType(String value) {
    if (value.startsWith('http://') || value.startsWith('https://')) {
      return 'URL';
    } else if (RegExp(r'^[0-9]{10,13}$').hasMatch(value)) {
      return 'ISBN';
    } else if (value.contains('@')) {
      return 'Email';
    } else if (RegExp(r'^\+?[0-9]{10,}$').hasMatch(value)) {
      return 'Phone';
    }
    return 'Text';
  }
  
  // ... rest of the methods remain the same
}