// lib/models/maintenance_info.dart
class MaintenanceInfo {
  final String content;
  final int date;
  final bool enable;

  MaintenanceInfo({
    required this.content,
    required this.date,
    required this.enable,
  });

  /// JSON → MaintenanceInfo
  factory MaintenanceInfo.fromJson(Map<String, dynamic> json) {
    return MaintenanceInfo(
      content: json['content'] as String,
      date: json['date'] as int,
      enable: json['enable'] as bool,
    );
  }

  /// MaintenanceInfo → JSON
  Map<String, dynamic> toJson() {
    return {
      'content': content,
      'date': date,
      'enable': enable,
    };
  }
}