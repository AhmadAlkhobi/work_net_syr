import 'package:e_commerce/core/utils/network_util.dart';

class PostModel {
  final int id;
  final String type;
  final String description;
  final String governorate;
  final List<String> skills;
  final String? jobType;
  final String? jobTitle;
  final String createdAt;
  final String userName;
  final String? userImage;
  bool isSaved;

  PostModel({
    required this.id,
    required this.type,
    required this.description,
    required this.governorate,
    required this.skills,
    this.jobType,
    this.jobTitle,
    required this.createdAt,
    required this.userName,
    this.userImage,
    this.isSaved = false,
  });

  factory PostModel.fromJson(Map<String, dynamic> json) {
    String? imageUrl = json['img'];

    if (imageUrl != null && !imageUrl.startsWith('http')) {
      imageUrl = 'http://${NetworkUtil.baseUrl}/storage/$imageUrl';
    }

    return PostModel(
      id: json['id'],
      type: json['type'],
      description: json['description'] ?? '',
      governorate: json['governorate'] ?? 'غير محدد',
      skills: json['skills'] != null ? List<String>.from(json['skills']) : [],
      jobType: json['job_type'],
      jobTitle: json['job_title'],
      createdAt: json['created_at'] ?? '',
      userName: json['name'] ?? 'مستخدم غير معروف',
      userImage: imageUrl,
      isSaved: false,
    );
  }
}
