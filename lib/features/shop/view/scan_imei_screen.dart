import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:mss_app/core/theme/app_colors.dart';
import 'package:mss_app/core/theme/app_text.dart';
import 'package:mss_app/core/utils/extensions.dart';
import 'package:mss_app/core/widgets/app_scaffold.dart';
import 'package:mss_app/core/widgets/page_header.dart';

/// Full-screen camera that returns the first 15-digit barcode it reads.
class ScanImeiScreen extends StatefulWidget {
  const ScanImeiScreen({super.key});

  @override
  State<ScanImeiScreen> createState() => _ScanImeiScreenState();
}

class _ScanImeiScreenState extends State<ScanImeiScreen> {
  final MobileScannerController _controller = MobileScannerController(
    formats: const <BarcodeFormat>[BarcodeFormat.all],
  );
  bool _done = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onDetect(BarcodeCapture capture) {
    if (_done) return;
    for (final code in capture.barcodes) {
      final digits = (code.rawValue ?? '').replaceAll(RegExp(r'\D'), '');
      final match = RegExp(r'\d{15}').firstMatch(digits);
      if (match != null) {
        _done = true;
        context.pop(match.group(0));
        return;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppPage(
      background: false,
      lightStatusBar: true,
      child: ColoredBox(
        color: AppColors.buttonBlack,
        child: Stack(
          fit: StackFit.expand,
          children: <Widget>[
            MobileScanner(
              controller: _controller,
              onDetect: _onDetect,
              errorBuilder: (context, error) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Text(
                    l10n.cameraUnavailable,
                    textAlign: TextAlign.center,
                    style: AppText.regular(color: AppColors.white),
                  ),
                ),
              ),
            ),
            Center(
              child: Container(
                width: 280,
                height: 160,
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.primary, width: 2),
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                child: Column(
                  children: <Widget>[
                    LeadingHeader(
                      title: Text(
                        l10n.scanImei,
                        style: AppText.large(color: AppColors.white),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      l10n.scanHint,
                      textAlign: TextAlign.center,
                      style: AppText.regular(color: AppColors.white),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
