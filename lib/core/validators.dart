class Validators {
  Validators._();

  static String? required(String? v, String label) =>
      (v == null || v.trim().isEmpty) ? '$label is required' : null;

  static String? email(String? v) {
    if (v == null || v.trim().isEmpty) return 'Email is required';
    final ok = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v.trim());
    return ok ? null : 'Enter a valid email address';
  }

  static String? fullName(String? v) {
    final t = v?.trim() ?? '';
    if (t.isEmpty) return 'Full name is required';
    if (t.length < 2) return 'Enter your full name';
    return null;
  }

  // Optional email check
  static String? optionalEmail(String? v) {
    if (v == null || v.trim().isEmpty) return null;
    final ok = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v.trim());
    return ok ? null : 'Enter a valid email address';
  }

  static String? address(String? v) {
    final t = v?.trim() ?? '';
    if (t.isEmpty) return 'Full address is required';
    if (t.length < 6) return 'Enter a more complete address';
    return null;
  }

  // Nepali mobile number check
  static String? phone(String? v) {
    if (v == null || v.trim().isEmpty) return 'Phone number is required';
    return RegExp(r'^9[78]\d{8}$').hasMatch(v.trim())
        ? null
        : 'Enter a valid 10-digit Nepali number';
  }

  static String? password(String? v) {
    if (v == null || v.isEmpty) return 'Password is required';
    if (v.length < 8) return 'Use at least 8 characters';
    return null;
  }

  // Password strength score (0 to 4)
  static int passwordStrength(String p) {
    var s = 0;
    if (p.length >= 8) s++;
    if (RegExp(r'[A-Z]').hasMatch(p)) s++;
    if (RegExp(r'\d').hasMatch(p)) s++;
    if (RegExp(r'[^A-Za-z0-9]').hasMatch(p)) s++;
    return s;
  }
}
