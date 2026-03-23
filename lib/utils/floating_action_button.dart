import 'package:flutter/material.dart';
import 'package:learn_app/theme/learn_app_theme.dart';

class PriceInBasicFloatingActionButton extends StatelessWidget {
  final VoidCallback onTapCallBack;
  final double padding;

  const PriceInBasicFloatingActionButton({
    Key? key,
    required this.onTapCallBack,
    this.padding = 0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: padding),
      child: InkWell(
        onTap: onTapCallBack,
        child: Container(
          height: 50,
          width: 50,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: headLine2Color,
          ),
          child: Icon(Icons.add, size: 30, color: introDotColor),
        ),
      ),
    );
  }
}
