
class Governorate {
  final int id;
  final String name;
  Governorate({required this.id, required this.name});
}

class AppData {
  static final List<Governorate> governorates = [
    Governorate(id: 1, name: 'دمشق'),
    Governorate(id: 2, name: 'ريف دمشق'),
    Governorate(id: 3, name: 'حمص'),
    Governorate(id: 4, name: 'حماه'),
    Governorate(id: 5, name: 'درعا'),
    Governorate(id: 6, name: 'حلب'),
    Governorate(id: 7, name: 'ادلب'),
    Governorate(id: 8, name: 'اللاذقية'),
    Governorate(id: 9, name: 'طرطوس'),
    Governorate(id: 10, name: 'القنيطرة'),
    Governorate(id: 11, name: 'السويداء '),
    Governorate(id: 12, name: 'الرقة'),
    Governorate(id: 13, name: 'الحسكة'),
    Governorate(id: 14, name: 'دير الزور'),
  ];

  static final Map<String, String> employmentStatuses = {
    'employed': 'موظف',
    'unemployed': 'غير موظف',
    'seeking_better_opportunity': 'أبحث عن فرصة أفضل',
  };

  static final Map<String, String> educationLevels = {
    'PhD': 'دكتوراه',
    'Master': 'ماجستير',
    'Higher Diploma': 'دبلوم عالي',
    'Diploma': 'دبلوم',
    'Bachelor': 'بكالوريوس',
    'High School': 'ثانوية',
    'Middle School': 'اعدادية',
    'None': 'لا يوجد',
  };

  static final Map<String, String> employmentTypes = {
    'full-time': 'دوام كامل',
    'part-time': 'دوام جزئي',
    'freelance': 'عمل حر',
    'volunteer': 'تطوع',
    'training': 'تدريب',
    'temporary': 'مؤقت',
    'contracts': 'عقود',
  };

  static String getEmploymentStatusDisplay(String? key) {
    return employmentStatuses[key] ?? key ?? '';
  }

  static String getEducationLevelDisplay(String? key) {
    return educationLevels[key] ?? key ?? '';
  }

  static String getEmploymentTypeDisplay(String? key) {
    return employmentTypes[key] ?? key ?? '';
  }
}
