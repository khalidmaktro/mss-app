import 'package:material_ui/material_ui.dart';
import 'package:mss_app/core/theme/app_assets.dart';
import 'package:mss_app/core/theme/app_colors.dart';
import 'package:mss_app/core/theme/app_shadows.dart';
import 'package:mss_app/core/theme/app_text.dart';
import 'package:mss_app/core/utils/css_gradient.dart';
import 'package:mss_app/core/utils/extensions.dart';
import 'package:mss_app/core/utils/formatters.dart';
import 'package:mss_app/core/widgets/app_card.dart';
import 'package:mss_app/core/widgets/app_svg.dart';

/// Opens the alarm time sheet (Figma 4306:8756 night / 4306:9514 day).
/// Resolves to minutes after midnight, or null when cancelled.
Future<int?> pickAlarmTime(
  BuildContext context, {
  required bool on,
  required int initialMinute,
}) {
  return showModalBottomSheet<int>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.white,
    barrierColor: const Color(0x80000000),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(36)),
    ),
    builder: (_) => _TimeSheet(on: on, initialMinute: initialMinute),
  );
}

class _TimeSheet extends StatefulWidget {
  const _TimeSheet({required this.on, required this.initialMinute});

  final bool on;
  final int initialMinute;

  @override
  State<_TimeSheet> createState() => _TimeSheetState();
}

class _TimeSheetState extends State<_TimeSheet> {
  static const List<int> _minutes = <int>[0, 15, 30, 45];

  late int _minute = _snap(widget.initialMinute);
  late final FixedExtentScrollController _hourCtrl;
  late final FixedExtentScrollController _minCtrl;
  late final FixedExtentScrollController _ampmCtrl;

  static int _snap(int m) => ((m / 15).round() * 15) % 1440;

  int get _hour12 => (_minute ~/ 60) % 12 == 0 ? 12 : (_minute ~/ 60) % 12;
  bool get _pm => _minute >= 720;

  @override
  void initState() {
    super.initState();
    // Looping wheels start far from 0 so they can scroll both ways.
    _hourCtrl = FixedExtentScrollController(initialItem: 1200 + _hour12 - 1);
    _minCtrl = FixedExtentScrollController(
      initialItem: 400 + _minutes.indexOf(_minute % 60),
    );
    _ampmCtrl = FixedExtentScrollController(initialItem: _pm ? 1 : 0);
  }

  @override
  void dispose() {
    _hourCtrl.dispose();
    _minCtrl.dispose();
    _ampmCtrl.dispose();
    super.dispose();
  }

  void _compose({int? hour12, int? minute, bool? pm}) {
    final h12 = hour12 ?? _hour12;
    final m = minute ?? _minute % 60;
    final p = pm ?? _pm;
    final h24 = (h12 % 12) + (p ? 12 : 0);
    setState(() => _minute = h24 * 60 + m);
  }

  void _jumpTo(int minute) {
    final h12 = (minute ~/ 60) % 12 == 0 ? 12 : (minute ~/ 60) % 12;
    final base = _hourCtrl.selectedItem - (_hour12 - 1);
    _hourCtrl.animateToItem(
      base + h12 - 1,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
    );
    final mBase = _minCtrl.selectedItem - _minutes.indexOf(_minute % 60);
    _minCtrl.animateToItem(
      mBase + _minutes.indexOf(minute % 60),
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
    );
    _ampmCtrl.animateToItem(
      minute >= 720 ? 1 : 0,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
    );
    setState(() => _minute = minute);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = Fmt.of(context);
    final picks = widget.on
        ? <(int, String, String)>[
            (18 * 60, AppIcons.sunOrange22, AppIcons.sunRed22),
            (21 * 60, AppIcons.moonPurple22, AppIcons.moonRed22),
            (23 * 60, AppIcons.moonPurple22, AppIcons.moonRed22),
          ]
        : <(int, String, String)>[
            (6 * 60, AppIcons.sunOrange22, AppIcons.sunRed22),
            (9 * 60, AppIcons.sunOrange22, AppIcons.sunRed22),
            (10 * 60, AppIcons.sunOrange22, AppIcons.sunRed22),
          ];

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 26),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              width: 44,
              height: 5,
              decoration: BoxDecoration(
                color: const Color(0xFFD9D9DE),
                borderRadius: BorderRadius.circular(3),
              ),
            ),
            const SizedBox(height: 14),
            _Hero(on: widget.on, time: fmt.minuteOfDay(_minute)),
            const SizedBox(height: 14),
            _Wheels(
              hourCtrl: _hourCtrl,
              minCtrl: _minCtrl,
              ampmCtrl: _ampmCtrl,
              amLabel: fmt.amPm(pm: false),
              pmLabel: fmt.amPm(pm: true),
              onHour: (i) => _compose(hour12: i % 12 + 1),
              onMinute: (i) => _compose(minute: _minutes[i % 4]),
              onAmPm: (i) => _compose(pm: i == 1),
            ),
            const SizedBox(height: 14),
            Row(
              children: <Widget>[
                for (var i = 0; i < picks.length; i++) ...<Widget>[
                  if (i > 0) const SizedBox(width: 10),
                  Expanded(
                    child: _QuickPick(
                      label: fmt.minuteOfDay(picks[i].$1),
                      icon: _minute == picks[i].$1 ? picks[i].$3 : picks[i].$2,
                      selected: _minute == picks[i].$1,
                      onTap: () => _jumpTo(picks[i].$1),
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: <Widget>[
                Expanded(
                  child: Pressable(
                    onTap: () => Navigator.of(context).pop(),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: const Color(0xFFE0E0E5),
                          width: 1.5,
                        ),
                      ),
                      child: Text(l10n.cancel, style: AppText.large()),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: Pressable(
                    onTap: () => Navigator.of(context).pop(_minute),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: AppShadows.brand,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          const AppSvg(AppIcons.checkWhite20, box: 20),
                          const SizedBox(width: 8),
                          Text(
                            l10n.setTime,
                            style: AppText.large(color: AppColors.white),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero({required this.on, required this.time});

  final bool on;
  final String time;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final ink = on ? AppColors.white : AppColors.text;
    final content = Padding(
      padding: const EdgeInsets.only(left: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SizedBox(height: on ? 22 : 20),
          Opacity(
            opacity: on ? 0.75 : 0.6,
            child: Text(
              on ? l10n.alarmTurnsOnAt : l10n.alarmTurnsOffAt,
              style: AppText.regularMedium(color: ink),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            time,
            style: AppText.xLarge(color: ink)
                .copyWith(fontSize: 52, height: 60 / 52),
          ),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.fromLTRB(12, 6, 14, 6),
            decoration: BoxDecoration(
              color: on ? const Color(0x29FFFFFF) : const Color(0xD9FFFFFF),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                AppSvg(
                  on ? AppIcons.shieldWhite16 : AppIcons.bellOrange16,
                  box: 16,
                ),
                const SizedBox(width: 6),
                Text(
                  on ? l10n.nightShopClosed : l10n.dayShopOpen,
                  style: AppText.smallMedium(color: ink),
                ),
              ],
            ),
          ),
        ],
      ),
    );

    return ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: SizedBox(
        height: 160,
        width: double.infinity,
        child: on
            ? CssGradientBox(
                angleDeg: 151.19676566770903,
                colors: const <Color>[
                  Color(0xFF171233),
                  Color(0xFF4D1238),
                  Color(0xFFC71A4D),
                ],
                stops: const <double>[0.14286, 0.57143, 0.85714],
                child: LayoutBuilder(
                  builder: (context, c) {
                    // Decorations are anchored to the right edge (design 388).
                    double x(double left) => c.maxWidth - (388 - left);
                    return Stack(
                      children: <Widget>[
                        Positioned(
                          left: x(230),
                          top: -60,
                          child: const AppSvg(AppIcons.nightMoonGlow),
                        ),
                        for (final (l, t, a) in <(double, double, String)>[
                          (236, 18, AppIcons.star6),
                          (262, 108, AppIcons.star4a),
                          (300, 128, AppIcons.star5),
                          (340, 18, AppIcons.star4b),
                          (372, 110, AppIcons.star6),
                          (210, 46, AppIcons.star4a),
                          (355, 140, AppIcons.star4b),
                          (236, 18, AppIcons.star4c),
                        ])
                          Positioned(left: x(l), top: t, child: AppSvg(a)),
                        Positioned(
                          left: x(290),
                          top: 22,
                          child: Container(
                            width: 72,
                            height: 72,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: const Color(0x29FFFFFF),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: const Color(0x59FFFFFF),
                                width: 1.5,
                              ),
                            ),
                            child: const AppSvg(AppIcons.moonWhite36, box: 36),
                          ),
                        ),
                        content,
                      ],
                    );
                  },
                ),
              )
            : Stack(
                children: <Widget>[
                  const Positioned.fill(
                    child: FittedBox(
                      fit: BoxFit.cover,
                      alignment: Alignment.centerRight,
                      child: AppSvg(AppIcons.dayScene),
                    ),
                  ),
                  content,
                ],
              ),
      ),
    );
  }
}

class _Wheels extends StatelessWidget {
  const _Wheels({
    required this.hourCtrl,
    required this.minCtrl,
    required this.ampmCtrl,
    required this.amLabel,
    required this.pmLabel,
    required this.onHour,
    required this.onMinute,
    required this.onAmPm,
  });

  final FixedExtentScrollController hourCtrl;
  final FixedExtentScrollController minCtrl;
  final FixedExtentScrollController ampmCtrl;
  final String amLabel;
  final String pmLabel;
  final ValueChanged<int> onHour;
  final ValueChanged<int> onMinute;
  final ValueChanged<int> onAmPm;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(26),
      child: Container(
        height: 220,
        color: AppColors.cardBackground,
        child: Stack(
          children: <Widget>[
            Positioned(
              left: 12,
              right: 12,
              top: 82,
              height: 56,
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.primary, width: 1.5),
                  boxShadow: AppShadows.soft,
                ),
              ),
            ),
            Row(
              children: <Widget>[
                Expanded(
                  flex: 140,
                  child: _Wheel(
                    controller: hourCtrl,
                    looping: true,
                    labels: <String>[for (var h = 1; h <= 12; h++) '$h'],
                    onChanged: onHour,
                  ),
                ),
                Expanded(
                  flex: 110,
                  child: _Wheel(
                    controller: minCtrl,
                    looping: true,
                    labels: const <String>['00', '15', '30', '45'],
                    onChanged: onMinute,
                  ),
                ),
                Expanded(
                  flex: 138,
                  child: _Wheel(
                    controller: ampmCtrl,
                    looping: false,
                    labels: <String>[amLabel, pmLabel],
                    onChanged: onAmPm,
                  ),
                ),
              ],
            ),
            Positioned(
              left: 0,
              right: 0,
              top: 92,
              child: FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: 140 / 388,
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    ':',
                    style: AppText.xLarge(color: AppColors.primary)
                        .copyWith(fontSize: 28),
                  ),
                ),
              ),
            ),
            const Positioned(
              left: 0,
              right: 0,
              top: 0,
              height: 70,
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: <Color>[Color(0xF2F4F4F4), Color(0x00F4F4F4)],
                    ),
                  ),
                ),
              ),
            ),
            const Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: 70,
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: <Color>[Color(0xF2F4F4F4), Color(0x00F4F4F4)],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Wheel extends StatelessWidget {
  const _Wheel({
    required this.controller,
    required this.looping,
    required this.labels,
    required this.onChanged,
  });

  final FixedExtentScrollController controller;
  final bool looping;
  final List<String> labels;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    Widget item(int index) => AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final ready =
            controller.hasClients && controller.position.hasContentDimensions;
        final selected = ready
            ? controller.selectedItem
            : controller.initialItem;
        // Looping wheels hand each item its position in the list, not its
        // absolute row, so compare positions modulo the list length.
        final n = labels.length;
        final raw = ((index - selected) % n + n) % n;
        final distance = looping
            ? (raw < n - raw ? raw : n - raw)
            : (index - selected).abs();
        final label = labels[index % labels.length];
        return Center(
          child: distance == 0
              ? Text(
                  label,
                  style: AppText.xLarge(color: AppColors.primary)
                      .copyWith(fontSize: 30, height: 36 / 30),
                )
              : Opacity(
                  opacity: distance == 1 ? 0.65 : 0.3,
                  child: Text(
                    label,
                    style: AppText.large(color: AppColors.textSecondary),
                  ),
                ),
        );
      },
    );

    return ListWheelScrollView.useDelegate(
      controller: controller,
      itemExtent: 44,
      diameterRatio: 100,
      physics: const FixedExtentScrollPhysics(),
      onSelectedItemChanged: onChanged,
      childDelegate: looping
          ? ListWheelChildLoopingListDelegate(
              children: <Widget>[
                for (var i = 0; i < labels.length; i++) item(i),
              ],
            )
          : ListWheelChildBuilderDelegate(
              childCount: labels.length,
              builder: (context, i) => item(i),
            ),
    );
  }
}

class _QuickPick extends StatelessWidget {
  const _QuickPick({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final String icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: selected,
      button: true,
      child: Pressable(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: selected ? const Color(0xFFFFF0F5) : AppColors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: selected ? AppColors.primary : const Color(0xFFE5E5EB),
              width: selected ? 1.5 : 1,
            ),
          ),
          child: Column(
            children: <Widget>[
              AppSvg(icon, box: 22),
              const SizedBox(height: 2),
              Text(
                label,
                style: AppText.regularMedium(
                  color: selected ? AppColors.primary : AppColors.text,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
