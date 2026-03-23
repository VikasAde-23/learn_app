import 'package:flutter/material.dart';

Color headLine1Color = Color(0xFF293039);
Color headLine2Color = Color(0xFF16A02C);
Color whiteColor = Color(0xFFFFFFFF);
Color errorColor = Color(0xFFFD0D1B);
Color backGroundColor = Color(0xFFF7F7F7);
Color priceInputBorderColor = Color(0xFFE4E4E4);
Color buttonBgColor = const Color(0xFFD54A4A);
Color redColor = const Color(0xFFD43939);
Color greyWhiteColor = const Color(0xFF868686);
Color black12Color = const Color(0xFF121212);
Color black17Color = const Color(0xFF171717);
Color inActiveColor = const Color(0xFFE0E0E0);
Color graphBackgroundColor = const Color(0xFFD7F3DD);
Color priceBorderColor = const Color(0xFFE4E4E4);
Color blackColor = Colors.black;
Color unTickColor = const Color(0xFFECECEC);
Color blackGrey = const Color(0xFF1C1C1C);
Color timerTextColor = Color(0xFF767676);
Color introDotColor = const Color(0xFFFFF536);
Color hideGreyColor = const Color(0xFF8B8B8B);
Color transparentColor = Colors.transparent;
Color blueFilter = const Color(0xFF0094FF);
Color boxBorderColor = const Color(0xFFD7D7D7);
Color dateColor = const Color(0xFF0066FF);
Color black37Color = const Color(0xFF373737);
Color greyTitleColor = const Color(0xFF7E7E7E);
Color calendarDateColor = const Color(0xFF262D33);
Color filterType = const Color(0xFF737373);
Color blackGreyColor = const Color(0xFF414141);
Color toolTipColor = const Color(0xFF39A74A);
Color scaffoldBackGroundColor = const Color(0xFFEFF3EF);
Color underLineColor = const Color(0xFF1B85FB);
Color greyColor = const Color(0xFF818181);
Color pinkAccent = Colors.pinkAccent;
Color starColor = const Color(0xFFFFC107);
Color unSelectedColor = const Color(0xFFD6F5DB);
Color inActiveText = const Color(0xFF797979);
Color termsAndConditionsColor = Color(0xFF4D4D4D);
Color secondary7AColor = const Color(0xFF7A7A7A);
Color greyTextColor = const Color(0xFF353535);
Color lightGrey8EColor = const Color(0xFF8E8E8E);
Color skyBlue11Color = const Color(0xFF1167EB);









TextTheme buildPriceInTextTheme() {
  return TextTheme(
      displayLarge: TextStyle(
          fontSize: 28,
          color: headLine1Color,
          fontWeight: FontWeight.w600,
          height: 1.2),
      displayMedium: TextStyle(
          fontSize: 22.0,
          color: headLine2Color,
          fontWeight: FontWeight.w600,
          height: 1.2),
      displaySmall: TextStyle(
          fontSize: 18.0,
          color: whiteColor,
          fontWeight: FontWeight.w600,
          height: 1.2),
      headlineMedium: TextStyle(
          fontSize: 15.0,
          color: termsAndConditionsColor,
          fontWeight: FontWeight.w600,
          height: 1.2),
      bodyLarge: TextStyle(
          fontSize: 14.0,
          color: headLine2Color,
          fontWeight: FontWeight.w500,
          height: 1.2),
      bodyMedium: TextStyle(
          fontSize: 12.0,
          color: headLine1Color,
          fontWeight: FontWeight.w500,
          height: 1.2),
      titleMedium: TextStyle(
          fontSize: 10.0,
          color: whiteColor,
          fontWeight: FontWeight.w600,
          height: 1.2),
      titleSmall: TextStyle(
          fontSize: 16.0,
          color: headLine1Color,
          fontWeight: FontWeight.w500,
          height: 1.2),
      headlineLarge: TextStyle(
          fontSize: 20.0,
          color: headLine1Color,
          fontWeight: FontWeight.w600,
          height: 1.2),
      titleLarge: TextStyle(
          fontSize: 7.0,
          color: headLine1Color,
          fontWeight: FontWeight.w500,
          height: 1.2));
}

