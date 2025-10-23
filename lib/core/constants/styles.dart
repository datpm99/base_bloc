import 'package:flutter/material.dart';

class Styles {
  /// Colors.
  static const primaryColor = Color(0xff54C5EB);

  // White.
  static const white1 = Color(0xffD4D4DB);
  static const white2 = Color(0xffF4F4F4);
  static const white3 = Color(0xffE8E8E8);

  // Grey.
  static const grey1 = Color(0xffD6D6D6);
  static const grey2 = Color(0xffBDBDBD);
  static const grey3 = Color(0xffBBBBBB);
  static const grey4 = Color(0xff6D6D6D);
  static const grey5 = Color(0xff9FA2B4);
  static const grey6 = Color(0xff8E8EA1);
  static const grey7 = Color(0xffD9D9D9);

  // Black.
  static const black1 = Color(0xff22242C);
  static Color black2 = Colors.black.withValues(alpha: 0.25);

  // Red.
  static const red1 = Color(0xffFF4A55);

  /// TextStyles.
  static TextStyle getTextStyle({
    Color? color,
    double? font,
    FontWeight? fontWeight,
    double? letterSpacing,
    double? height,
  }) => TextStyle(
    color: color,
    fontSize: font,
    fontWeight: fontWeight,
    fontFamily: 'Roboto',
    letterSpacing: letterSpacing,
    height: height,
  );

  // Small.
  static TextStyle smallText({Color color = black1}) =>
      getTextStyle(color: color, font: 12, fontWeight: FontWeight.w400);

  static TextStyle smallTextW500({Color color = black1}) =>
      getTextStyle(color: color, font: 12, fontWeight: FontWeight.w500);

  static TextStyle smallTextW600({Color color = black1}) =>
      getTextStyle(color: color, font: 12, fontWeight: FontWeight.w600);

  static TextStyle smallTextW700({Color color = black1}) =>
      getTextStyle(color: color, font: 12, fontWeight: FontWeight.w700);

  static TextStyle smallTextW800({Color color = black1}) =>
      getTextStyle(color: color, font: 12, fontWeight: FontWeight.w800);

  static TextStyle smallTextW900({Color color = black1}) =>
      getTextStyle(color: color, font: 12, fontWeight: FontWeight.w900);

  // Normal.
  static TextStyle normalText({Color color = black1, double size = 14}) =>
      getTextStyle(color: color, font: size, fontWeight: FontWeight.w400);

  static TextStyle normalTextW500({Color color = black1, double size = 14}) =>
      getTextStyle(color: color, font: size, fontWeight: FontWeight.w500);

  static TextStyle normalTextW600({Color color = black1, double size = 14}) =>
      getTextStyle(color: color, font: size, fontWeight: FontWeight.w600);

  static TextStyle normalTextW700({Color color = black1, double size = 14}) =>
      getTextStyle(color: color, font: size, fontWeight: FontWeight.w700);

  static TextStyle normalTextW800({Color color = black1, double size = 14}) =>
      getTextStyle(color: color, font: size, fontWeight: FontWeight.w800);

  static TextStyle normalTextW900({Color color = black1, double size = 14}) =>
      getTextStyle(color: color, font: size, fontWeight: FontWeight.w900);

  // Medium.
  static TextStyle mediumText({Color color = black1}) =>
      getTextStyle(color: color, font: 16, fontWeight: FontWeight.w400);

  static TextStyle mediumTextW500({Color color = black1}) =>
      getTextStyle(color: color, font: 16, fontWeight: FontWeight.w500);

  static TextStyle mediumTextW600({Color color = black1}) =>
      getTextStyle(color: color, font: 16, fontWeight: FontWeight.w600);

  static TextStyle mediumTextW700({Color color = black1}) =>
      getTextStyle(color: color, font: 16, fontWeight: FontWeight.w700);

  static TextStyle mediumTextW800({Color color = black1}) =>
      getTextStyle(color: color, font: 16, fontWeight: FontWeight.w800);

  static TextStyle mediumTextW900({Color color = black1}) =>
      getTextStyle(color: color, font: 16, fontWeight: FontWeight.w900);

  // Big.
  static TextStyle bigText({Color color = black1}) =>
      getTextStyle(color: color, font: 18, fontWeight: FontWeight.w400);

  static TextStyle bigTextW500({Color color = black1}) =>
      getTextStyle(color: color, font: 18, fontWeight: FontWeight.w500);

  static TextStyle bigTextW600({Color color = black1}) =>
      getTextStyle(color: color, font: 18, fontWeight: FontWeight.w600);

  static TextStyle bigTextW700({Color color = black1}) =>
      getTextStyle(color: color, font: 18, fontWeight: FontWeight.w700);

  static TextStyle bigTextW800({Color color = black1}) =>
      getTextStyle(color: color, font: 18, fontWeight: FontWeight.w800);

  static TextStyle bigTextW900({Color color = black1}) =>
      getTextStyle(color: color, font: 18, fontWeight: FontWeight.w900);

  static TextStyle textUnderline({
    Color color = black1,
    double size = 14,
    FontWeight fWeight = FontWeight.w400,
  }) => TextStyle(
    color: color,
    fontSize: size,
    fontWeight: fWeight,
    decoration: TextDecoration.underline,
    fontFamily: 'Roboto',
  );

  /// Border TextField.
  static OutlineInputBorder inputBorder({
    Color color = grey6,
    double radius = 8,
    double borderWidth = 1,
  }) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(radius),
      borderSide: BorderSide(color: color, width: borderWidth),
    );
  }

  /// Border Dialog.
  static OutlinedBorder borderDialog({double radius = 8}) {
    return RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius));
  }

  /// Box shadow.
  //0px 4px 8px rgba(0, 0, 0, 0.15);
  static List<BoxShadow> boxShadow1() {
    return [
      const BoxShadow(
        color: Color.fromRGBO(0, 0, 0, 0.15),
        blurRadius: 8,
        offset: Offset(0, 4),
      ),
    ];
  }

  /// BoxDecoration.
  static BoxDecoration boxDecoration1({
    double radius = 8,
    Color color = Colors.white,
  }) {
    return BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(radius),
    );
  }
}
