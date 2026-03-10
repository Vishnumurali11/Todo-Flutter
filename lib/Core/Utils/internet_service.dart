import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_todo_app/Common/Widgets/no_internet_dialog.dart';
import 'package:flutter_todo_app/Core/Utils/network_helper.dart';
import 'package:get/get.dart';

class InternetServices extends GetxService {
  final Connectivity _connectivity = Connectivity();

  @override
  void onInit() {
    _connectivity.onConnectivityChanged.listen(_updateConnectionStatus);
    super.onInit();
  }

  Future<void> checkStatus() async {
    final noInternet = await NetworkHelper.isNotConnected();
    if (noInternet) {
      showNoInternetAlert();
    }
  }

  void _updateConnectionStatus(List<ConnectivityResult> connection) {
    if (connection.contains(ConnectivityResult.none)) {
      showNoInternetAlert();
    } else {
      if (Get.isDialogOpen == true) {
        Get.back();
      }
    }
  }

  void showNoInternetAlert() =>
      Get.dialog(barrierDismissible: false, NoInternetDialog(onRetry: retry));

  void retry() {
    if (Get.isDialogOpen == true) {
      Get.back();
      checkStatus();
    }
  }
}
