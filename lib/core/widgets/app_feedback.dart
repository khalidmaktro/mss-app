import 'package:material_ui/material_ui.dart';
import 'package:mss_app/core/theme/app_colors.dart';
import 'package:mss_app/core/theme/app_text.dart';
import 'package:mss_app/core/widgets/app_buttons.dart';

/// Floating dark snackbar in the app's type style.
void showAppSnack(BuildContext context, String message, {bool error = false}) {
  final messenger = ScaffoldMessenger.of(context);
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: error ? AppColors.primary : AppColors.buttonBlack,
        margin: const EdgeInsets.fromLTRB(20, 0, 20, 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: Text(
          message,
          style: AppText.smallMedium(color: AppColors.white),
        ),
      ),
    );
}

/// Rounded white bottom sheet with a drag handle.
Future<T?> showAppSheet<T>(
  BuildContext context, {
  required Widget Function(BuildContext context) builder,
}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (ctx) => Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(ctx).bottom),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.stroke,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              builder(ctx),
            ],
          ),
        ),
      ),
    ),
  );
}

/// Simple informational sheet (terms, privacy, forgot password).
Future<void> showInfoSheet(
  BuildContext context, {
  required String title,
  required String body,
  required String closeLabel,
}) {
  return showAppSheet<void>(
    context,
    builder: (ctx) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Text(title, style: AppText.large()),
        const SizedBox(height: 8),
        Flexible(
          child: SingleChildScrollView(
            child: Text(body, style: AppText.regular()),
          ),
        ),
        const SizedBox(height: 20),
        AppButton(
          label: closeLabel,
          height: 48,
          radius: 24,
          onPressed: () => Navigator.of(ctx).pop(),
        ),
      ],
    ),
  );
}

/// Confirmation sheet; resolves to true when confirmed.
Future<bool> confirmSheet(
  BuildContext context, {
  required String title,
  required String body,
  required String confirmLabel,
  required String cancelLabel,
}) async {
  final result = await showAppSheet<bool>(
    context,
    builder: (ctx) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Text(title, style: AppText.large()),
        const SizedBox(height: 8),
        Text(body, style: AppText.regular()),
        const SizedBox(height: 20),
        AppButton(
          label: confirmLabel,
          height: 48,
          radius: 24,
          onPressed: () => Navigator.of(ctx).pop(true),
        ),
        const SizedBox(height: 10),
        AppButton(
          label: cancelLabel,
          height: 48,
          radius: 24,
          style: AppButtonStyle.outline,
          onPressed: () => Navigator.of(ctx).pop(false),
        ),
      ],
    ),
  );
  return result ?? false;
}

/// Centered spinner in brand colour.
class AppLoader extends StatelessWidget {
  const AppLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(32),
        child: CircularProgressIndicator(color: AppColors.primary),
      ),
    );
  }
}

/// Error block with retry, used when a load fails.
class AppErrorView extends StatelessWidget {
  const AppErrorView({
    super.key,
    required this.message,
    required this.retryLabel,
    required this.onRetry,
  });

  final String message;
  final String retryLabel;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40),
      child: Column(
        children: <Widget>[
          Text(message, textAlign: TextAlign.center, style: AppText.regular()),
          const SizedBox(height: 16),
          AppButton(
            label: retryLabel,
            height: 48,
            radius: 24,
            expand: false,
            padding: const EdgeInsets.symmetric(horizontal: 32),
            onPressed: onRetry,
          ),
        ],
      ),
    );
  }
}

/// Muted message for empty lists, in a white card.
class EmptyCard extends StatelessWidget {
  const EmptyCard({super.key, required this.title, this.body});

  final String title;
  final String? body;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const <BoxShadow>[
          BoxShadow(
            color: Color(0x1A000000),
            offset: Offset(0, 6),
            blurRadius: 24,
          ),
        ],
      ),
      child: Column(
        children: <Widget>[
          Text(title, style: AppText.medium(), textAlign: TextAlign.center),
          if (body != null) ...<Widget>[
            const SizedBox(height: 4),
            Text(body!, style: AppText.small(), textAlign: TextAlign.center),
          ],
        ],
      ),
    );
  }
}
