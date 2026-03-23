import 'package:flutter/material.dart';
import 'package:learn_app/core/size_config/size_config.dart';
import 'package:learn_app/theme/learn_app_theme.dart';

class LearnAppBarWithSingleTitle extends AppBar {
  final String header;
  final bool isBack;
  final VoidCallback? onBackButtonPressed;

  LearnAppBarWithSingleTitle(
    BuildContext context, {
    Key? key,
    required this.header,
    this.isBack = false,
    this.onBackButtonPressed,
  }) : super(
         key: key,
         elevation: 3,
         toolbarHeight: SizeConfig.isTablet ? 80 : 60,
         automaticallyImplyLeading: false,
         titleSpacing: isBack ? 0 : null,
         leading: (isBack) ? _leadingWidget(onBackButtonPressed) : null,
         title: Padding(
           padding: EdgeInsets.only(left: SizeConfig.isTablet ? 10.0 : 0),
           child: Text(
             header,
             style: Theme.of(
               context,
             ).textTheme.displaySmall!.copyWith(color: headLine1Color),
           ),
         ),
       );
}

Widget _leadingWidget(VoidCallback? onBackButtonPressed) {
  return BackButton(color: headLine1Color, onPressed: onBackButtonPressed);
}
