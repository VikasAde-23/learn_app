import 'package:flutter/material.dart';
import 'package:learn_app/theme/learn_app_theme.dart';

class OnoLoader {
  static Color _black = Colors.black;
  static bool _isLoaderVisible = false;

  static void show(BuildContext context) {
    if (_isLoaderVisible) return;
    _isLoaderVisible = true;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return WillPopScope(
          onWillPop: () async => false,
          child: Container(
            height: double.infinity,
            width: double.infinity,
            color: _black.withOpacity(.45),
            child: onoLoaderWidget(),
          ),
        );
      },
    );
  }

  static onoLoaderWidget() {
    return Center(
      child: Container(
        height: 50,
        width: 50,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          image: DecorationImage(
            image: AssetImage('assets/images/loader.png'),
            fit: BoxFit.fill,
          ),
        ),
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(headLine2Color),
        ),
      ),
    );
  }

  static void hide(BuildContext context) {
    if (_isLoaderVisible) Navigator.of(context, rootNavigator: true).pop();
    _isLoaderVisible = false;
  }
}
