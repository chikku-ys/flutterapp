/// Handy [String] helpers used across the app.
extension StringX on String {
  /// 'hello world' -> 'Hello world'
  String get capitalized =>
      isEmpty ? this : '${this[0].toUpperCase()}${substring(1)}';

  /// 'hello world' -> 'Hello World'
  String get titleCased => split(' ')
      .map((w) => w.isEmpty ? w : w.capitalized)
      .join(' ');

  bool get isValidEmail => RegExp(
        r"^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9-]+(?:\.[a-zA-Z0-9-]+)*$",
      ).hasMatch(trim());
}

extension NullableStringX on String? {
  bool get isNullOrBlank => this == null || this!.trim().isEmpty;
  bool get isNotNullOrBlank => !isNullOrBlank;
}
