class Validators {
  Validators._();

  static String? phone(String? value) {
    if (value == null || value.isEmpty) return null;
    if (!RegExp(r'^[6-9]').hasMatch(value)) {
      return 'Mobile number must start with 6, 7, 8 or 9'; // ← added {}
    }
    if (value.length == 10 && RegExp(r'^(\d)\1{9}$').hasMatch(value)) {
      return 'Enter a valid mobile number'; // ← added {}
    }
    if (value.length == 10 && !RegExp(r'^[6-9]\d{9}$').hasMatch(value)) {
      return 'Enter a valid Indian mobile number'; // ← added {}
    }
    return null;
  }

  static String? dob(String? value) {
    if (value == null || value.isEmpty) return 'Date of birth is required';
    if (!RegExp(r'^\d{2}/\d{2}/\d{4}$').hasMatch(value)) {
      return 'Enter date in DD/MM/YYYY format';
    }
    try {
      final parts = value.split('/');
      final dob = DateTime(
        int.parse(parts[2]),
        int.parse(parts[1]),
        int.parse(parts[0]),
      );
      final today = DateTime.now();
      int age = today.year - dob.year;
      if (today.month < dob.month ||
          (today.month == dob.month && today.day < dob.day)) {
        age--; // ← added {}
      }
      if (age < 18) return 'Age must be at least 18 years';
      if (age > 75) return 'Age must be less than 75 years';
    } catch (_) {
      return 'Enter a valid date';
    }
    return null;
  }

  static String? pan(String? value) {
    if (value == null || value.isEmpty) return 'PAN is required';
    if (!RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]{1}$').hasMatch(value.toUpperCase())) {
      return 'Enter a valid PAN (e.g. ABCDE1234F)';
    }
    return null;
  }
}
