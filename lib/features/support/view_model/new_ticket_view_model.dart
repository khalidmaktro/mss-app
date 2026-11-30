import 'package:mss_app/core/base/base_view_model.dart';
import 'package:mss_app/core/data/models/ticket_model.dart';
import 'package:mss_app/core/data/models/user_model.dart';
import 'package:mss_app/core/data/repositories/auth_repository.dart';
import 'package:mss_app/core/data/repositories/support_repository.dart';
import 'package:mss_app/core/localization/l10n/app_localizations.dart';
import 'package:mss_app/core/network/api_result.dart';
import 'package:mss_app/core/utils/validators.dart';

class PickedAttachment {
  const PickedAttachment({required this.name, required this.sizeBytes});

  final String name;
  final int sizeBytes;
}

class NewTicketViewModel extends BaseViewModel {
  NewTicketViewModel({required this._repo, required this._auth});

  static const int maxAttachmentBytes = 5 * 1024 * 1024;
  static const List<String> allowedExtensions = <String>[
    'png',
    'jpg',
    'jpeg',
    'pdf',
  ];

  final SupportRepository _repo;
  final AuthRepository _auth;

  String? titleError;
  String? descriptionError;
  String? phoneError;
  String? attachmentError;
  PickedAttachment? attachment;

  UserModel? get user => _auth.currentUser;

  void clearPhoneError() {
    if (phoneError == null) return;
    phoneError = null;
    refreshUi();
  }

  /// Validates and stores a picked file.
  void setAttachment(PickedAttachment file, AppLocalizations l10n) {
    final ext = file.name.split('.').last.toLowerCase();
    if (!allowedExtensions.contains(ext)) {
      attachmentError = l10n.errorFileType;
    } else if (file.sizeBytes > maxAttachmentBytes) {
      attachmentError = l10n.errorFileTooLarge;
    } else {
      attachment = file;
      attachmentError = null;
    }
    refreshUi();
  }

  void removeAttachment() {
    attachment = null;
    attachmentError = null;
    refreshUi();
  }

  Future<TicketModel?> submit({
    required String title,
    required String description,
    required String phone,
    required AppLocalizations l10n,
  }) async {
    titleError = Validators.required(title, l10n);
    descriptionError = Validators.required(description, l10n);
    phoneError = Validators.phone(phone, l10n);
    if (titleError != null || descriptionError != null || phoneError != null) {
      refreshUi();
      return null;
    }
    setLoading();
    final result = await _repo.createTicket(
      title: title,
      description: description,
      phone: Validators.normalizePhone(phone),
      attachmentName: attachment?.name,
    );
    switch (result) {
      case Success(:final data):
        setSuccess();
        return data;
      case Failure(:final exception):
        setError(exception.toString(), error: exception);
        return null;
    }
  }
}
