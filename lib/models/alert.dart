class AlertEvent {
  final String id;
  final String machineId;
  final String message;
  final String severity;
  final String status;
  final String? actedBy;
  final String timestamp;

  AlertEvent({
    required this.id,
    required this.machineId,
    required this.message,
    required this.severity,
    required this.status,
    this.actedBy,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'machineId': machineId,
      'message': message,
      'severity': severity,
      'status': status,
      'actedBy': actedBy,
      'timestamp': timestamp,
    };
  }
}
