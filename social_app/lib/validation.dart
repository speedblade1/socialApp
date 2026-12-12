final _email = RegExp(
  r'^[\w!#$%&*+/=?^{}~.-]+@(?:[a-z\d](?:[a-z\d-]*[a-z\d])?\.)+[a-z]{2,}$',
  caseSensitive: false,
);
final _phone = RegExp(r'^\+?(?:\d|\(\d+\))(?:[ .-]*(?:\d|\(\d+\)))*$');
final _nonDigits = RegExp(r'\D');

String? requiredField(String? value, String label) {
  if ((value ?? '').trim().isEmpty) return 'Enter $label.';
  return null;
}

String? validateEmail(String? value) {
  final email = (value ?? '').trim();
  final missing = requiredField(email, 'your email address');
  if (missing != null) return missing;

  final localPart = email.split('@').first;
  if (!_email.hasMatch(email) ||
      localPart.startsWith('.') ||
      localPart.endsWith('.') ||
      localPart.contains('..')) {
    return 'Enter a valid email address.';
  }
  return null;
}

String? validatePhone(String? value) {
  final phone = (value ?? '').trim();
  final missing = requiredField(phone, 'your phone number');
  if (missing != null) return missing;

  final digitCount = phone.replaceAll(_nonDigits, '').length;
  if (!_phone.hasMatch(phone) || digitCount < 7 || digitCount > 15) {
    return 'Enter a valid phone number (7–15 digits).';
  }

  return null;
}

String? validatePassword(String? value) =>
    requiredField(value, 'your password');

String? confirmPassword(String? value, String password) {
  return requiredField(value, 'your password again') ??
      (value == password ? null : 'Passwords do not match.');
}
