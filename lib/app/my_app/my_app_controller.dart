import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:e_commerce/ui/shared/utils.dart';
import 'package:get/get.dart';

class MyAppController extends GetxController {
  @override
  void onInit() async {
    ConnectivityResult result = await connectivity.checkConnectivity();
    connectivityService.connectivityStatusController
        .add(connectivityService.getStauts(result));

    super.onInit();
  }
}
