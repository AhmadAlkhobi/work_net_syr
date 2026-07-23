
class ProfileModel {
  final int id;
  final String name;
  final String? imageUrl;
  final String? birthDate;
  final int? age;
  final String? cvUrl;
  final String? residenceArea;
  final String? gender;
  final String? employmentStatus;
  final String? governorate;
  final List<String> skills;
  final DesiredJobModel? desiredJob;
  final EducationalQualificationModel? educationalQualification;
  final List<SocialLinkModel> socialLinks;
  final List<CertificateModel> certificates;
  final List<ExperienceModel> experiences;

  ProfileModel({
    required this.id,
    required this.name,
    this.imageUrl,
    this.birthDate,
    this.age,
    this.cvUrl,
    this.residenceArea,
    this.gender,
    this.employmentStatus,
    this.governorate,
    required this.skills,
    this.desiredJob,
    this.educationalQualification,
    required this.socialLinks,
    required this.certificates,
    required this.experiences,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      id: json['id'],
      name: json['name'] ?? '',
      imageUrl: json['img'],
      birthDate: json['BD'],
      age: json['age'],
      cvUrl: json['cv_path'],
      residenceArea: json['residence_area'],
      gender: json['gender'],
      employmentStatus: json['employment_status'],
      governorate: json['governorate'],
      skills: json.containsKey('skills') && json['skills'] != null
          ? List<String>.from(json['skills'])
          : [],
      desiredJob: json.containsKey('desired_job') && json['desired_job'] != null
          ? DesiredJobModel.fromJson(json['desired_job'])
          : null,
      educationalQualification: json.containsKey('educational_qualification') &&
              json['educational_qualification'] != null
          ? EducationalQualificationModel.fromJson(
              json['educational_qualification'])
          : null,
      socialLinks:
          json.containsKey('social_links') && json['social_links'] != null
              ? (json['social_links'] as List)
                  .map((link) => SocialLinkModel.fromJson(link))
                  .toList()
              : [],
      certificates:
          json.containsKey('certificates') && json['certificates'] != null
              ? (json['certificates'] as List)
                  .map((cert) => CertificateModel.fromJson(cert))
                  .toList()
              : [],
      experiences:
          json.containsKey('experiences') && json['experiences'] != null
              ? (json['experiences'] as List)
                  .map((exp) => ExperienceModel.fromJson(exp))
                  .toList()
              : [],
    );
  }
}

class DesiredJobModel {
  final String? jobTitle;
  final String? jobLocation;
  final String? employmentType;
  DesiredJobModel({this.jobTitle, this.jobLocation, this.employmentType});
  factory DesiredJobModel.fromJson(Map<String, dynamic> json) =>
      DesiredJobModel(
          jobTitle: json['job_title'],
          jobLocation: json['job_location'],
          employmentType: json['employment_type']);
}

class EducationalQualificationModel {
  final String? educationLevel;
  final String? institutionName;
  final String? major;
  final String? graduationDate;
  EducationalQualificationModel(
      {this.educationLevel,
      this.institutionName,
      this.major,
      this.graduationDate});
  factory EducationalQualificationModel.fromJson(Map<String, dynamic> json) =>
      EducationalQualificationModel(
          educationLevel: json['education_level'],
          institutionName: json['institution_name'],
          major: json['major'],
          graduationDate: json['graduation_date']);
}

class SocialLinkModel {
  final int id;
  final String platform;
  final String url;
  SocialLinkModel(
      {required this.id, required this.platform, required this.url});
  factory SocialLinkModel.fromJson(Map<String, dynamic> json) =>
      SocialLinkModel(
          id: json['id'], platform: json['platform'], url: json['url']);
}

class CertificateModel {
  final int id;
  final String name;
  final String issuedAt;
  CertificateModel(
      {required this.id, required this.name, required this.issuedAt});
  factory CertificateModel.fromJson(Map<String, dynamic> json) =>
      CertificateModel(
          id: json['id'], name: json['name'], issuedAt: json['issued_at']);
}

class ExperienceModel {
  final int id;
  final String jobTitle;
  final int yearsOfExperience;
  final String jobDescription;
  ExperienceModel(
      {required this.id,
      required this.jobTitle,
      required this.yearsOfExperience,
      required this.jobDescription});
  factory ExperienceModel.fromJson(Map<String, dynamic> json) =>
      ExperienceModel(
          id: json['id'],
          jobTitle: json['job_title'],
          yearsOfExperience: json['years_of_experience'],
          jobDescription: json['job_description']);
}
