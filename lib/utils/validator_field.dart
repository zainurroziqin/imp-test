class ValidatorField {
  static String? validateEmail(String? value) {
    String pattern =
        r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$';
    RegExp regex = RegExp(pattern);
    if (value == null) return 'Email can\'t be empty';
    if (value.isEmpty || !regex.hasMatch(value)) {
      return 'Email is not valid';
    }
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null) return 'Password can\'t be empty';
    if (value.isEmpty || value.length < 8) {
      return 'Password must be longer than 8 characters';
    }
    return null;
  }

  static String? validatePasswordMatch(String? value, String? value2) {
    if (value == null) return 'Password can\'t be empty';
    if (value.isEmpty || value != value2) {
      return 'Password doesn\'t match';
    }
    return null;
  }

  static String? validateEmpty(String? value) {
    if (value == null || value.isEmpty) {
      return 'Field can\'t be empty';
    }
    return null;
  }

  static String? validateLength(String? value, int length) {
    if (value == null) return 'Field can\'t be empty';
    if (value.length < length) {
      return 'Field must be longer than $length characters';
    }
    return null;
  }
}
