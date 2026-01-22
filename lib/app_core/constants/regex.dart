/// Regular expression patterns for validation
class RegexPatterns {
  // Email pattern
  static final RegExp email = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  // Phone pattern (10 digits)
  static final RegExp phone = RegExp(r'^\d{10}$');

  // Password pattern (at least 8 chars, 1 uppercase, 1 lowercase, 1 digit)
  static final RegExp password = RegExp(
    r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d).{8,}$',
  );

  // Username pattern (3-20 alphanumeric chars and underscores)
  static final RegExp username = RegExp(r'^[a-zA-Z0-9_]{3,20}$');

  // URL pattern
  static final RegExp url = RegExp(
    r'^https?:\/\/(www\.)?[-a-zA-Z0-9@:%._\+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b([-a-zA-Z0-9()@:%_\+.~#?&//=]*)$',
  );
}
