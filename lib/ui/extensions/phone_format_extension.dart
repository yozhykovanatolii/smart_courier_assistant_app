extension PhoneFormatExtension on String {
  String withoutUkraineCode() {
    return replaceFirst(RegExp(r'^\+?380\s*'), '');
  }
}
