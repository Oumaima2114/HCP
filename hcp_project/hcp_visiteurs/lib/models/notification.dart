class NotificationModel {
  final String id;
  final String contenu;
  final DateTime dateEnvoi;

  NotificationModel({
    required this.id,
    required this.contenu,
    required this.dateEnvoi,
  });

  factory NotificationModel.fromMap(Map<String, dynamic> data) => NotificationModel(
    id: data['id'],
    contenu: data['contenu'],
    dateEnvoi: DateTime.parse(data['dateEnvoi']),
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'contenu': contenu,
    'dateEnvoi': dateEnvoi.toIso8601String(),
  };
} 