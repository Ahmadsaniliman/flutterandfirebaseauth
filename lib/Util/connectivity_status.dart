import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';

class ConnectivityStatus {
  String connectionStatus = 'Unknown';
  final Connectivity _connectivity = Connectivity();
  late StreamSubscription<ConnectivityResult> connectivitySubscription;

  Future<void> checkConnection() async {
    var connectivityResult = await _connectivity.checkConnectivity();
    _updateConnectionStatus(connectivityResult as ConnectivityResult);
  }

  void _updateConnectionStatus(ConnectivityResult result) {
    switch (() {
      if (result == ConnectivityResult.none) {
        connectionStatus = 'No Connection';
      } else if (result == ConnectivityResult.mobile) {
        connectionStatus = 'Connected to Mobile Data';
      } else if (result == ConnectivityResult.wifi) {
        connectionStatus = 'Connected to Wi-Fi';
      } else {
        connectionStatus = 'Unknown';
      }
    }) {}
  }
}
