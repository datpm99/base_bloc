import 'package:easy_localization/easy_localization.dart';

class Validators {
  static String? empty(String? val, String label) {
    if (val!.trim().isEmpty) return 'error.msg_empty'.tr(args: [label.tr()]);
    return null;
  }

  static String? email(String? val) {
    if (val!.trim().isEmpty) return 'error.msg_empty'.tr(args: ['Email']);
    return '';
  }

  static String? phone(String? val) {
    val = val!.trim();
    RegExp regex = RegExp(
      r"^(0)(3[2-9]|5[6|8|9]|7[0|6-9]|8[0-6|8|9]|9[0-4|6-9])[0-9]{7}\b",
    );
    if (val.isEmpty) return 'error.msg_empty'.tr(args: ['phone']);
    if (val.length < 10) return 'error.msg_invalid'.tr(args: ['phone']);
    if (val.length > 11) return 'error.msg_invalid'.tr(args: ['phone']);
    if (val.contains(' ')) return 'error.msg_invalid'.tr(args: ['phone']);
    if (!regex.hasMatch(val)) {
      return 'error.msg_invalid'.tr(args: ['phone']);
    }
    return '';
  }

  static String? changePassword(String? val, String name) {
    String pattern =
        r"^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[~@#$%^&*+=])[A-Za-z\d~@#$%^&*+=]{8,50}$";
    RegExp regex = RegExp(pattern);
    if (val!.isEmpty) return 'error.msg_empty'.tr(args: ['password']);

    if (val.length < 8) {
      return 'error.msg_length_pass'.tr(args: ['password']);
    }

    if (!regex.hasMatch(val)) {
      return 'error.msg_invalid'.tr(args: ['password']);
    }

    return null;
  }

  static String? matchPasswords(String? val1, String? val2) {
    if (val1 != val2) return 'error.msg_match_pass'.tr();
    return null;
  }
}
