import 'package:clean_framework/src/defaults/check_connectivity.dart';
import 'package:clean_framework/src/service/connectivity.dart';

class AlwaysOnlineConnectivity implements Connectivity {
  @override
  Future<ConnectivityStatus> getConnectivityStatus()async {
    if (await CheckConnectivity.getConnectionStatus()) {
    return Future.value(ConnectivityStatus.online);
    } else {
    return Future.value(ConnectivityStatus.offline);
    }
  }

  @override
  void registerConnectivityChangeListener(listener) {
    listener(ConnectivityStatus.online);
  }
}
