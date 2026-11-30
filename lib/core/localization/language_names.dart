/// Native names of supported languages (shown in their own script).
abstract final class LanguageNames {
  static String native(String code) => switch (code) {
    'bn' => 'বাংলা',
    'zh' => '中文',
    _ => 'English',
  };

  /// Two-letter badge shown in the Language screen tile.
  static String badge(String code) => switch (code) {
    'bn' => 'বা',
    'zh' => '中',
    _ => 'EN',
  };
}
