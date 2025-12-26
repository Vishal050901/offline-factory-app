class Downtime {
  final String id;
  final String machineId;
  final String reason;
  final String startTime;
  final String? endTime;
  final int synced;

  Downtime({
    required this.id,
    required this.machineId,
    required this.reason,
    required this.startTime,
    this.endTime,
    required this.synced,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'machineId': machineId,
      'reason': reason,
      'startTime': startTime,
      'endTime': endTime,
      'synced': synced,
    };
  }
}
