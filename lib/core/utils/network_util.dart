import 'dart:convert';

import 'package:bot_toast/bot_toast.dart';

import 'package:http/http.dart' as http;
import 'package:path/path.dart' as path;

import 'package:http_parser/http_parser.dart';

import '../enums/request_type.dart';

class NetworkUtil {
  static String baseUrl = '192.168.44.127:8000';

  static Future<dynamic> sendRequest({
    required RequestType type,
    required String route,
    Map<String, dynamic>? body,
    Map<String, dynamic>? params,
    Map<String, String>? headers,
  }) async {
    var url = Uri.http(baseUrl, route, params);
    print("------- 🕵️‍♂️ API REQUEST SENT 🕵️‍♂️ -------");
    print("URL: $url");
    print("METHOD: ${type.name}");
    print("HEADERS: $headers");
    print("BODY: ${body != null ? jsonEncode(body) : 'No Body'}");
    print("----------------------------------");
    http.Response response;

    switch (type) {
      case RequestType.GET:
        response = await http.get(url, headers: headers);
        break;
      case RequestType.POST:
        response =
            await http.post(url, body: jsonEncode(body), headers: headers);
        break;
      case RequestType.DELETE:
        response =
            await http.delete(url, body: jsonEncode(body), headers: headers);
        break;
      case RequestType.PUT:
        response =
            await http.put(url, body: jsonEncode(body), headers: headers);
        break;
    }
    print("------- 🕵️‍♂️ API RESPONSE RECEIVED 🕵️‍♂️ -------");
    print("STATUS CODE: ${response.statusCode}");
    print("RAW RESPONSE BODY: ${response.body}");
    print("----------------------------------");
    Map<String, dynamic> jsonResponse = {};
    dynamic result;
    String decodedBody = Utf8Codec().decode(response.bodyBytes);

    try {
      result = jsonDecode(decodedBody);
    } catch (e) {}

    jsonResponse.putIfAbsent(
        'response', () => result ?? {'message': decodedBody});

    jsonResponse.putIfAbsent('statusCode', () => response.statusCode);

    return jsonResponse;
  }

  static Future<dynamic> sendMultipartRequest({
    required String route,
    required RequestType type,
    Map<String, String>? headers,
    Map<String, dynamic>? params,
    required Map<String, String> fields,
    Map<String, String>? files,
  }) async {
    try {
      var request =
          http.MultipartRequest(type.name, Uri.http(baseUrl, route, params));

      request.fields.addAll(fields);

      if (files != null && files.isNotEmpty) {
        for (var entry in files.entries) {
          if (entry.value.isNotEmpty) {
            var file = await http.MultipartFile.fromPath(
              entry.key,
              entry.value,
              filename: path.basename(entry.value),
              contentType: getContentType(entry.value),
            );
            request.files.add(file);
          }
        }
      }

      if (headers != null) request.headers.addAll(headers);

      print("------- 🕵️‍♂️ MULTIPART REQUEST SENT 🕵️‍♂️ -------");
      print("URL: ${request.url}");
      print("METHOD: ${request.method}");
      print("HEADERS: ${request.headers}");
      print("FIELDS: ${request.fields}");
      print(
          "FILES: ${request.files.map((e) => '(${e.field}: ${e.filename})').toList()}");
      print("----------------------------------");

      var streamedResponse = await request.send();
      var responseString = await streamedResponse.stream.bytesToString();

      print("------- 🕵️‍♂️ MULTIPART RESPONSE RECEIVED 🕵️‍♂️ -------");
      print("STATUS CODE: ${streamedResponse.statusCode}");
      print("RAW RESPONSE BODY: $responseString");
      print("----------------------------------");

      Map<String, dynamic> responseJson = {};
      responseJson['statusCode'] = streamedResponse.statusCode;

      if (responseString.isNotEmpty) {
        responseJson['response'] = jsonDecode(responseString);
      }

      return responseJson;
    } catch (error) {
      BotToast.showText(text: "حدث خطأ في رفع الملفات: ${error.toString()}");
      return {
        'statusCode': 500,
        'response': {'message': 'حدث خطأ في رفع الملفات'}
      };
    }
  }

  static MediaType getContentType(String filePath) {
    var ext = path.extension(filePath).toLowerCase();
    if (ext == ".png") {
      return MediaType.parse("image/png");
    } else if (ext == ".jpg" || ext == ".jpeg") {
      return MediaType.parse("image/jpeg");
    } else if (ext == '.pdf') {
      return MediaType.parse("application/pdf");
    } else if (ext == '.doc' || ext == '.docx') {
      return MediaType.parse("application/msword");
    } else {

      return MediaType.parse("application/octet-stream");
    }
  }
}
