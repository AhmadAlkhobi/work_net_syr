
class CommonResponse<T> {
  int? statusCode;
  late String message;
  T? data;

  CommonResponse.fromJson(Map<String, dynamic> json) {
    statusCode = json['statusCode'];

    dynamic potentialData;
    String potentialMessage = '';

    if (json.containsKey('response') && json['response'] is Map) {
      final responseMap = json['response'] as Map<String, dynamic>;
      potentialData = responseMap['data'];
      potentialMessage = responseMap['message'] ?? '';
    } else if (json.containsKey('data')) {
      potentialData = json['data'];
      potentialMessage = json['message'] ?? '';
    } else {
      potentialMessage = json['message'] ?? 'رسالة غير متوفرة';
    }

    data = potentialData;
    message = potentialMessage;
  }

  bool get getStatus => statusCode.toString().startsWith('2');
}
