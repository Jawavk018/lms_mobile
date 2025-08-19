part of core;

const kTextColor = Color(0xFF1E2432);
const kTextMediumColor = Color(0xFF53627C);
const kTextLightColor = Color(0xFFACB1C0);
const kInactiveChartColor = Color(0xFFEAECEF);

class AppColors {
  static const primaryColor = Color(0xFF0A0606);
  static const lightBlack = Color(0xFF1B1919);
  static const simpleGrey = Color(0xFF999CA3);
  static const iconGrey = Color(0xFF83879C);

  static const Color lightbrown = Color(0xFF757575);

  static const purple = Color(0xFF6932D6);
  static const deepPurple = Color(0xFF9C27B0);
  static const lightPurple = Color(0xFF9575CD);
  static const lightGreen = Color(0xFF50C878);
  static const customColor = Color(0xFFC3A9F7);

  static const darkBlack = Color(0xFF000000);
  static const blueGradient = Color(0xFF3C70E8);
  static const blue = Color(0xFF2F80ED);
  static const darkBlue = Color(0xFF1B5BB0);
  static const lightBlue = Color(0xFF529BFA);

  static const darkGrey = Color(0xFF616161);
  static const grey = Color(0xFF909090);
  static const lightGrey = Color(0xFFEAEAEA);
  static const lighterGrey = Color(0xFFF7F7F8);
  static const ashGrey = Color(0xFF1A1A1A);

  static const red = Color(0xFFA60A0A);
  static const brown = Color(0xFF292929);
  static const ashBlack = Color(0xFF2B2728);
  static const black = Color(0xDD000000);
  static const white = Color(0xFFF7F7F8);
  static const ashBlackShade = Color(0xFF3E3C3C);
  static const limeGreen = Color(0xFF88C941);
  static const progressGreen = Color(0xFF82EE71);

  static const green = Color(0xff29C195);
  static const darkgreen = Color(0xFF4CAF50);
  static const lightyellow = Color(0xFFFFF59D);
  static const yellow = Color(0xffF0BF41);
  static const darkYellow = Color(0xFFFDD835);
  static const lightScaffoldBackgroundColor = Color(0xFFF7F7F8);
  static const lightBackgroundColor = Color(0XFFFFFFFF);
  static const lightPrimaryColor = Color(0xFF42A5F5); // Color(0xFF2F80ED);
  static const lightPrimaryContainer = Color(0xFFEEF0F3);
  static const Color darkGray = Color(0xFF222222);
  static const darkPurple = Color(0xFF6932D6); // Define your color here
  static const goldColor = Color(0xFFFFB900);

  static const darkPrimaryColor = Colors.white24;
  static const darkPrimaryVariantColor = Colors.black;
  static const darkSecondaryColor = Colors.white;
  static const darkOnPrimaryColor = Colors.white;

  static const Color iconColor = lightPrimaryColor;

  static const appBlue1 = Color(0xff3682DB);
  static const appBlue2 = Color(0xff154C8D);

  static const appWhite = Color(0xffffffff);
  static const appBlack = Color(0xff000000);

  static const appGray1 = Color(0xffF5F5F5);
  static const appGray2 = Color(0xffD2D2D2);
  static const appGray3 = Color(0xff606060);
  static const appGray4 = Color(0xff353535);

  static const appRed = Color(0xffE24545);

  static LinearGradient purpleToLight = const LinearGradient(
    colors: [
      AppColors.purple,
      AppColors.purple,
      AppColors.lightPurple,
      AppColors.lightPurple
    ],
    begin: Alignment.topLeft,
    end: Alignment.topRight,
  );

  static LinearGradient yellowToLight = const LinearGradient(
    colors: [
      AppColors.darkYellow,
      AppColors.darkYellow,
      AppColors.lightyellow,
      AppColors.lightyellow
    ],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient gold = LinearGradient(
    colors: [
      Color(0xFF9E651E),
      Color(0xFFEDA82B),
      Color(0xFFFFD24F),
      Color(0xFFFFF4E1),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient silver = LinearGradient(
    colors: [
      Color(0xFFC0C0C0), // Silver color
      Color(0xFFB0B0B0),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient bronze = LinearGradient(
    colors: [
      Color(0xFFCD7F32), // Bronze color
      Color(0xFF8C4A2F),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient ashColor = LinearGradient(
    colors: [
      AppColors.ashGrey,
      AppColors.black,
      AppColors.black,
      AppColors.black
    ],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient purpleToDark = LinearGradient(
    colors: [AppColors.purple, AppColors.ashBlack, AppColors.black],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient darkToPurple = LinearGradient(
    colors: [AppColors.ashBlack, AppColors.black, AppColors.purple],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
