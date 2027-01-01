String? Function(String?) requiredField(String message) =>
    (value) => value == null || value.trim().isEmpty ? message : null;

String? validateEmail(String? value) {
  final email = value?.trim() ?? '';
  if (email.isEmpty) return 'Please enter your email';
  if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
    return 'Please enter a valid email address';
  }
  return null;
}

String? validatePhone(String? value) {
  final phone = value?.trim() ?? '';
  if (phone.isEmpty) return 'Please enter your phone number';
  if (!RegExp(r'^\+?[0-9 ]{8,15}$').hasMatch(phone)) {
    return 'Please enter a valid phone number';
  }
  return null;
}
