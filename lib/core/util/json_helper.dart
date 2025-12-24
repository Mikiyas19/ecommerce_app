import 'dart:convert';

class JsonHelper {
  static String listToJson<T>(List<T> list, Map<String, dynamic> Function(T) toJson) {
    return json.encode(list.map((item) => toJson(item)).toList());
  }

  static List<T> jsonToList<T>(String jsonString, T Function(Map<String, dynamic>) fromJson) {
    final List decoded = json.decode(jsonString);
    return decoded.map((item) => fromJson(item)).toList();
  }
}