class MissingConfigException implements Exception {
  MissingConfigException(this.errorMessage);

  final String errorMessage;

  @override
  String toString() => 'MissingApiConfigException: $errorMessage';
}
