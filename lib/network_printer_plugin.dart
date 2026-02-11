// You have generated a new plugin project without specifying the `--platforms`
// flag. A plugin project with no platform support was generated. To add a
// platform, run `flutter create -t plugin --platforms <platforms> .` under the
// same directory. You can also find a detailed instruction on how to add
// platforms in the `pubspec.yaml` at
// https://flutter.dev/to/pubspec-plugin-platforms.

import 'dart:io';

class NetworkPrinter {

  Socket? _socket;

  Future<void> connect(String host, int port) async {
    try {
      _socket = await Socket.connect(host, port, timeout: const Duration(seconds: 5));
    } catch(e) {
      rethrow;
    }
  }

  Future<void> write(List<int> data) async {
    try {
      _socket?.add(data);
    } catch(e) {
      rethrow;
    }
  }

  Future<void> disconnect() async {
    try {
      await _socket?.close();
    } catch(e) {
      rethrow;
    }
  }

}
