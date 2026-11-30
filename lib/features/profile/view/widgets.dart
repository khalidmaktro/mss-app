import 'package:material_ui/material_ui.dart';
import 'package:mss_app/core/data/models/user_model.dart';
import 'package:mss_app/core/theme/app_colors.dart';
import 'package:mss_app/core/theme/app_text.dart';

/// Circular user avatar: the profile photo when available, else initials.
class UserAvatar extends StatelessWidget {
  const UserAvatar({
    super.key,
    required this.user,
    required this.size,
    this.border = false,
  });

  final UserModel? user;
  final double size;
  final bool border;

  @override
  Widget build(BuildContext context) {
    final asset = user?.avatarAsset;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.red50,
        border: border ? Border.all(color: AppColors.white, width: 2) : null,
        image: asset == null
            ? null
            : DecorationImage(image: AssetImage(asset), fit: BoxFit.cover),
      ),
      alignment: Alignment.center,
      child: asset == null
          ? Text(
              user?.initials ?? '',
              style: AppText.large(color: AppColors.primary)
                  .copyWith(fontSize: size * 0.36),
            )
          : null,
    );
  }
}

/// Divider + key/value row used on My Shops & Devices.
class KeyValueRow extends StatelessWidget {
  const KeyValueRow({super.key, required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        const SizedBox(
          height: 1,
          width: double.infinity,
          child: ColoredBox(color: AppColors.stroke),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            children: <Widget>[
              Text(label, style: AppText.regular()),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  value,
                  style: AppText.regularMedium(),
                  textAlign: TextAlign.end,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
