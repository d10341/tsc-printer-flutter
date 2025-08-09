
import 'tsc_printer_flutter_platform_interface.dart';

class TscPrinterFlutter {
  Future<String?> getPlatformVersion() {
    return TscPrinterFlutterPlatform.instance.getPlatformVersion();
  }
}
