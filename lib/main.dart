import 'package:connectivity_plus/connectivity_plus.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timeago/timeago.dart' as timeago;

import 'app/my_app/my_app.dart';
import 'core/data/repository/shared_prefrence_repository.dart';
import 'core/services/booked_jobs_service.dart';
import 'core/services/connectivity_service.dart';
import 'core/services/saved_service.dart';
import 'core/utils/change_language_util.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  Get.put<SharedPreferences>(prefs, permanent: true);
  Get.lazyPut(() => SharedPrefrenceRepository(), fenix: true);

  Get.lazyPut(() => ChageLanguageUtil());

  await Get.putAsync(() async => SavedService());
  Get.put(BookedJobsService());

  Get.put(ConnectivityService());
  Get.put(Connectivity());
  timeago.setLocaleMessages('ar', timeago.ArMessages());

  runApp(MyApp());
}
