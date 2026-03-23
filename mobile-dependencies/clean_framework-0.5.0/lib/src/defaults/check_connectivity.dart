import 'package:connectivity_plus/connectivity_plus.dart';

class CheckConnectivity {
  static Future<bool> getConnectionStatus() async {
    bool isConnection = false;
    List<ConnectivityResult> connectivityResult =
    await (Connectivity().checkConnectivity());
    connectivityResult.forEach((value) {
      if (value == ConnectivityResult.mobile) {
        isConnection = true;
      } else if (value == ConnectivityResult.wifi) {
        isConnection = true;
      }
    });
    return isConnection;
  }
}
