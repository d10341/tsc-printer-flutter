import 'package:flutter_test/flutter_test.dart';
import 'package:tsc_printer_flutter/tsc_printer_flutter.dart';
import 'package:tsc_printer_flutter/tsc_printer_flutter_platform_interface.dart';
import 'package:tsc_printer_flutter/tsc_printer_flutter_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockTscPrinterFlutterPlatform
    with MockPlatformInterfaceMixin
    implements TscPrinterFlutterPlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final TscPrinterFlutterPlatform initialPlatform = TscPrinterFlutterPlatform.instance;

  test('$MethodChannelTscPrinterFlutter is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelTscPrinterFlutter>());
  });

  test('getPlatformVersion', () async {
    TscPrinterFlutter tscPrinterFlutterPlugin = TscPrinterFlutter();
    MockTscPrinterFlutterPlatform fakePlatform = MockTscPrinterFlutterPlatform();
    TscPrinterFlutterPlatform.instance = fakePlatform;

    expect(await tscPrinterFlutterPlugin.getPlatformVersion(), '42');
  });
}
