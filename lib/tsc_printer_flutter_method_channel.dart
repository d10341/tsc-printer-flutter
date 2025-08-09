import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'tsc_printer_flutter_platform_interface.dart';

/// An implementation of [TscPrinterFlutterPlatform] that uses method channels.
class MethodChannelTscPrinterFlutter extends TscPrinterFlutterPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('tsc_printer_flutter');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }
}
