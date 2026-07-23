import 'dart:convert';

import 'package:e_commerce/core/enums/data_type.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/token_info.dart';

class SharedPrefrenceRepository {
  SharedPreferences pref = Get.find<SharedPreferences>();

  static const String _savedPostIdsKey = 'saved_post_ids';
  String PREF_FIRST_LUNCH = 'first_lunch';
  String PREF_IS_LOGGED = 'is_logged';
  String PREF_LOGGIN_INFO = 'loggin_info';
  String PREF_TOKEN_INFO = 'token_info';
  String PREF_APP_LANG = 'app_language';

  void setLoggedIn(bool value) {
    setPrefrnce(type: DataType.BOOL, key: PREF_IS_LOGGED, value: value);
  }

  bool getLoggedIn() {
    if (pref.containsKey(PREF_IS_LOGGED))
      return getPrefrnce(PREF_IS_LOGGED);
    else
      return false;
  }

  void setFirstLunch(bool value) {
    setPrefrnce(
      type: DataType.BOOL,
      key: PREF_FIRST_LUNCH,
      value: value,
    );
  }

  bool getFirstLunch() {
    if (pref.containsKey(PREF_FIRST_LUNCH))
      return getPrefrnce(PREF_FIRST_LUNCH);
    else
      return true;
  }

  void setLogginInfo(List<String> value) {
    setPrefrnce(type: DataType.LISTSTRING, key: PREF_LOGGIN_INFO, value: value);
  }

  List<String> getLogginInfo() {
    if (pref.containsKey(PREF_LOGGIN_INFO)) {
      List<Object?> list = getPrefrnce(PREF_LOGGIN_INFO);
      List<String> result = [];

      list.forEach((element) {
        result.add(element.toString());
      });

      return result;
    } else
      return [];
  }

  TokenInfo getTokenInfo() {
    return TokenInfo.fromJson(jsonDecode(getPrefrnce(PREF_TOKEN_INFO)));

  }

  void setTokenInfo(TokenInfo info) {
    setPrefrnce(
        type: DataType.STRING,
        key: PREF_TOKEN_INFO,
        value: jsonEncode(info.toJson()));

  }

  void setAppLnaguage(String code) {
    setPrefrnce(type: DataType.STRING, key: PREF_APP_LANG, value: code);
  }

  String getAppLanguge() {
    if (pref.containsKey(PREF_APP_LANG)) {
      return getPrefrnce(PREF_APP_LANG);
    } else {

      return 'ar';
    }
  }

  List<int> getSavedPostIds() {
    final List<String> stringIds = pref.getStringList(_savedPostIdsKey) ?? [];
    return stringIds.map((id) => int.tryParse(id) ?? 0).toList();
  }

  Future<void> setSavedPostIds(List<int> ids) async {
    final stringIds = ids.map((id) => id.toString()).toList();
    await pref.setStringList(_savedPostIdsKey, stringIds);
  }

  Future<void> savePostId(int id) async {
    List<int> ids = getSavedPostIds();
    if (!ids.contains(id)) {
      ids.add(id);
      await setSavedPostIds(ids);
    }
  }

  Future<void> removePostId(int id) async {
    List<int> ids = getSavedPostIds();
    if (ids.contains(id)) {
      ids.remove(id);
      await setSavedPostIds(ids);
    }
  }

  setPrefrnce({
    required DataType type,
    required String key,
    required dynamic value,
  }) async {
    switch (type) {
      case DataType.STRING:
        await pref.setString(key, value);
        break;
      case DataType.INT:
        await pref.setInt(key, value);
        break;
      case DataType.BOOL:
        await pref.setBool(key, value);
        break;
      case DataType.DOUBLE:
        await pref.setDouble(key, value);
        break;
      case DataType.LISTSTRING:
        await pref.setStringList(key, value);
        break;
    }
  }

  dynamic getPrefrnce(String key) {
    return pref.get(key);
  }

  Future<void> clearAllData() async {
    await pref.clear();
  }
}
