import 'package:flutter/services.dart';

class ArChannelService {
  static const MethodChannel _channel = MethodChannel('nishchoy/ar');

  static Future<bool> checkSupport() async {
    return await _channel.invokeMethod('checkArSupport');
  }

  static Future<void> openArView() async {
    await _channel.invokeMethod('openArView');
  }
}
