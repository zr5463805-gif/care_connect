import 'package:material_ui/material_ui.dart';

class AppTheme {

  static const Color backgroundColor = Color(0xffF0F7F5);

  static const Color cardColor = Color(0xffF1FAF7);

  static const Color primaryColor = Color(0xff16A085);

  static const Color textColor = Color(0xff183B35);

  static const Color secondaryColor = Color(0xff287D68);

  static const Color whiteColor = Colors.white;

  static const Color greyColor = Colors.grey;

  // Container Decoration
  static BoxDecoration cardDecoration = BoxDecoration(
    color: cardColor,
    border: Border.all(
      color: textColor,
      width: 1,
    ),
    borderRadius: BorderRadius.circular(20),
  );

  // Button Style
  static ButtonStyle buttonStyle = ElevatedButton.styleFrom(
    backgroundColor: primaryColor,
    foregroundColor: whiteColor,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(30),
    ),
  );

}