
class NotificationUserModel {
  final int id;
  final String name;

  NotificationUserModel({required this.id, required this.name});

  factory NotificationUserModel.fromJson(Map<String, dynamic> json) {
    return NotificationUserModel(
      id: json['id'],
      name: json['name'] ?? '',
    );
  }
}

class NotificationModel {
  final String id;
  final String type;
  final String title;
  final String body;
  final int? postId;
  final NotificationUserModel? relatedUser;
  final DateTime createdAt;
  final bool isRead;

  NotificationModel({
    required this.id,
    required this.type,
    required this.title,
    required this.body,
    this.postId,
    this.relatedUser,
    required this.createdAt,
    required this.isRead,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {

    final data = json['data'] as Map<String, dynamic>;

    String notificationTitle =
        data['title'] ?? 'إشعار جديد';
    String notificationBody = data['body'] ??
        data['message'] ??
        'لديك رسالة جديدة';

    return NotificationModel(
      id: json['id'],
      type: data['type'],
      title: notificationTitle,
      body: notificationBody,
      postId: data['post_id'],
      relatedUser: data.containsKey('user')
          ? NotificationUserModel.fromJson(data['user'])
          : null,
      createdAt: DateTime.parse(json['created_at']),
      isRead:
          json['read_at'] != null,
    );
  }
}
