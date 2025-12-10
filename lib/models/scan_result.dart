import 'package:hive/hive.dart';

 // This will be generated

@HiveType(typeId: 0)
class ScanResult {
  @HiveField(0)
  final String content;
  
  @HiveField(1)
  final DateTime timestamp;
  
  @HiveField(2)
  final String type;
  
  ScanResult({
    required this.content,
    required this.timestamp,
    required this.type,
  });
  
  // Helper method to create Map (optional)
  Map<String, dynamic> toMap() {
    return {
      'content': content,
      'timestamp': timestamp.toIso8601String(),
      'type': type,
    };
  }
  
  // Factory method to create from Map (optional)
  factory ScanResult.fromMap(Map<String, dynamic> map) {
    return ScanResult(
      content: map['content'],
      timestamp: DateTime.parse(map['timestamp']),
      type: map['type'],
    );
  }
}