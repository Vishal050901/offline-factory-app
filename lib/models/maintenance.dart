class Maintenance {
  final String id;
  final String machineId;
  final String task;
  final String status;
  final String notes;
  final int synced;

  Maintenance({
    required this.id,
    required this.machineId,
    required this.task,
    required this.status,
    required this.notes,
    required this.synced,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'machineId': machineId,
      'task': task,
      'status': status,
      'notes': notes,
      'synced': synced,
    };
  }
}
