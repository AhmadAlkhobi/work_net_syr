import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

import '../../core/enums/connectivity_status.dart';
import '../../core/translation/app_translation.dart';
import '../../ui/shared/utils.dart';
import '../../ui/views/splash_view/splash_view.dart';
import 'my_app_controller.dart';

class MyApp extends StatelessWidget {
  MyApp({super.key});
  MyAppController controller = Get.put(MyAppController());
  @override
  Widget build(BuildContext context) {
    return StreamProvider(
      create: (BuildContext context) =>
          connectivityService.connectivityStatusController.stream,
      initialData: ConnectivityStatus.ONLINE,
      child: GetMaterialApp(
        locale: getLocal(),
        translations: AppTranslation(),
        debugShowCheckedModeBanner: false,

        builder: BotToastInit(),
        navigatorObservers: [BotToastNavigatorObserver()],
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
          primarySwatch: Colors.blue,
        ),
        home: SplashView(),
      ),
    );
  }
}

Locale getLocal() {
  String langCode = storage.getAppLanguge();

  if (langCode == 'ar')
    return Locale('ar', 'SA');
  else if (langCode == 'en')
    return Locale('en', 'US');
  else
    return Locale('fr', 'FR');
}
