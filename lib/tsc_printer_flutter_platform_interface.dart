import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'tsc_printer_flutter_method_channel.dart';

abstract class TscPrinterFlutterPlatform extends PlatformInterface {
  /// Constructs a TscPrinterFlutterPlatform.
  TscPrinterFlutterPlatform() : super(token: _token);

  static final Object _token = Object();

  static TscPrinterFlutterPlatform _instance = MethodChannelTscPrinterFlutter();

  /// The default instance of [TscPrinterFlutterPlatform] to use.
  ///
  /// Defaults to [MethodChannelTscPrinterFlutter].
  static TscPrinterFlutterPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [TscPrinterFlutterPlatform] when
  /// they register themselves.
  static set instance(TscPrinterFlutterPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
