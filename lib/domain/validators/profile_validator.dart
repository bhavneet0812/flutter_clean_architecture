/// Profile validator
class ProfileValidator {
  static String? validateName(String? name) {
    if (name == null || name.isEmpty) {
      return 'Name is required';
    }
    if (name.length < 2) {
      return 'Name must be at least 2 characters';
    }
    return null;
  }

  static String? validatePhoneNumber(String? phone) {
    if (phone == null || phone.isEmpty) {
      return 'Phone number is required';
    }
    final cleanPhone = phone.replaceAll(RegExp(r'\D'), '');
    if (cleanPhone.length != 10) {
      return 'Phone number must be 10 digits';
    }
    return null;
  }

  static String? validateBio(String? bio) {
    if (bio != null && bio.length > 500) {
      return 'Bio must be less than 500 characters';
    }
    return null;
  }
}
