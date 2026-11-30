import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mss_app/core/base/base_view.dart';
import 'package:mss_app/core/di/locator.dart';
import 'package:mss_app/core/logger/app_logger.dart';
import 'package:mss_app/core/network/api_exception.dart';
import 'package:mss_app/core/routing/routes.dart';
import 'package:mss_app/core/theme/app_assets.dart';
import 'package:mss_app/core/theme/app_colors.dart';
import 'package:mss_app/core/theme/app_text.dart';
import 'package:mss_app/core/utils/extensions.dart';
import 'package:mss_app/core/utils/phone_input_formatter.dart';
import 'package:mss_app/core/widgets/app_buttons.dart';
import 'package:mss_app/core/widgets/app_card.dart';
import 'package:mss_app/core/widgets/app_feedback.dart';
import 'package:mss_app/core/widgets/app_scaffold.dart';
import 'package:mss_app/core/widgets/app_svg.dart';
import 'package:mss_app/core/widgets/app_text_field.dart';
import 'package:mss_app/core/widgets/page_header.dart';
import 'package:mss_app/features/support/view_model/new_ticket_view_model.dart';

/// New Ticket (Figma 366:3626).
class NewTicketScreen extends StatefulWidget {
  const NewTicketScreen({super.key});

  @override
  State<NewTicketScreen> createState() => _NewTicketScreenState();
}

class _NewTicketScreenState extends State<NewTicketScreen> {
  final _title = TextEditingController();
  final _description = TextEditingController();
  final _phone = TextEditingController();
  bool _prefilled = false;

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    _phone.dispose();
    super.dispose();
  }

  Future<void> _pick(NewTicketViewModel vm) async {
    final l10n = context.l10n;
    try {
      final files = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: NewTicketViewModel.allowedExtensions,
      );
      if (files.isEmpty) return;
      final file = files.single;
      final size = await file.xFile.length();
      vm.setAttachment(
        PickedAttachment(name: file.name, sizeBytes: size),
        l10n,
      );
    } on PlatformException catch (e, st) {
      AppLogger.e('File picker failed', e, st);
      if (mounted) showAppSnack(context, l10n.errorUnknown, error: true);
    }
  }

  Future<void> _submit(NewTicketViewModel vm) async {
    FocusScope.of(context).unfocus();
    final l10n = context.l10n;
    final ticket = await vm.submit(
      title: _title.text,
      description: _description.text,
      phone: _phone.text,
      l10n: l10n,
    );
    if (!mounted) return;
    if (ticket != null) {
      showAppSnack(context, l10n.ticketSubmitted(ticket.id));
      context.pushReplacement(Routes.ticket(ticket.id));
    } else if (vm.hasError) {
      final e = vm.error;
      showAppSnack(
        context,
        e is ApiException ? e.localizedMessage(l10n) : l10n.errorUnknown,
        error: true,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final labelStyle = AppText.regularMedium();
    return AppPage(
      child: BaseView<NewTicketViewModel>(
        create: (_) => locator<NewTicketViewModel>(),
        builder: (context, vm, _) {
          if (!_prefilled && vm.user != null) {
            _prefilled = true;
            _phone.text = BdPhoneInputFormatter.format(
              BdPhoneInputFormatter.digitsOf(vm.user!.phone),
            );
          }
          return PageBody(
            children: <Widget>[
              CenteredHeader(title: l10n.newTicketTitle),
              AppCard(
                radius: 24,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    AppTextField(
                      label: l10n.problemTitle,
                      labelStyle: labelStyle,
                      hint: l10n.problemTitleHint,
                      controller: _title,
                      variant: AppFieldVariant.filledLarge,
                      errorText: vm.titleError,
                      textCapitalization: TextCapitalization.sentences,
                      textInputAction: TextInputAction.next,
                    ),
                    const SizedBox(height: 16),
                    AppTextField(
                      label: l10n.description,
                      labelStyle: labelStyle,
                      hint: l10n.descriptionHint,
                      controller: _description,
                      variant: AppFieldVariant.filledLarge,
                      errorText: vm.descriptionError,
                      maxLines: 3,
                      height: 110,
                      textCapitalization: TextCapitalization.sentences,
                    ),
                    const SizedBox(height: 16),
                    AppTextField(
                      label: l10n.phoneNumber,
                      labelStyle: labelStyle,
                      hint: l10n.enterNumberHint,
                      controller: _phone,
                      variant: AppFieldVariant.filledLarge,
                      errorText: vm.phoneError,
                      onChanged: (_) => vm.clearPhoneError(),
                      helperText: l10n.callbackHelper,
                      keyboardType: TextInputType.phone,
                      inputFormatters: <TextInputFormatter>[
                        BdPhoneInputFormatter(),
                      ],
                      leading: const AppSvg(AppIcons.phoneGrey, box: 20),
                    ),
                    const SizedBox(height: 16),
                    Text(l10n.attachment, style: labelStyle),
                    const SizedBox(height: 8),
                    _AttachmentBox(vm: vm, onPick: () => _pick(vm)),
                    if (vm.attachmentError != null) ...<Widget>[
                      const SizedBox(height: 6),
                      Text(
                        vm.attachmentError!,
                        style: AppText.small(color: AppColors.primary)
                            .copyWith(fontSize: 13),
                      ),
                    ],
                    const SizedBox(height: 16),
                    AppButton(
                      label: l10n.submitTicket,
                      height: 48,
                      radius: 24,
                      shadow: const <BoxShadow>[],
                      loading: vm.isLoading,
                      onPressed: () => _submit(vm),
                    ),
                  ],
                ),
              ),
              Text(l10n.replyNote, style: AppText.small()),
            ],
          );
        },
      ),
    );
  }
}

class _AttachmentBox extends StatelessWidget {
  const _AttachmentBox({required this.vm, required this.onPick});

  final NewTicketViewModel vm;
  final VoidCallback onPick;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final file = vm.attachment;
    return Pressable(
      onTap: onPick,
      child: CustomPaint(
        foregroundPainter: _DashedBorderPainter(),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              const AppSvg(AppIcons.galleryAddRed, box: 26),
              const SizedBox(width: 12),
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      file?.name ?? l10n.addPhotoOrFile,
                      style: AppText.regularMedium(color: AppColors.primary),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      file == null
                          ? l10n.attachmentHint
                          : '${(file.sizeBytes / 1024).ceil()} KB',
                      style: AppText.small(),
                    ),
                  ],
                ),
              ),
              if (file != null) ...<Widget>[
                const SizedBox(width: 12),
                Semantics(
                  button: true,
                  label: l10n.removeAttachment,
                  child: GestureDetector(
                    onTap: vm.removeAttachment,
                    child: const Icon(
                      Icons.close_rounded,
                      size: 20,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// 1.5px dashed #E0E0E0 rounded border (CSS `border-dashed`).
class _DashedBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rrect = RRect.fromRectAndRadius(
      (Offset.zero & size).deflate(0.75),
      const Radius.circular(16),
    );
    final paint = Paint()
      ..color = AppColors.stroke
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    final path = Path()..addRRect(rrect);
    for (final metric in path.computeMetrics()) {
      var d = 0.0;
      while (d < metric.length) {
        canvas.drawPath(metric.extractPath(d, d + 6), paint);
        d += 10;
      }
    }
  }

  @override
  bool shouldRepaint(_DashedBorderPainter oldDelegate) => false;
}
