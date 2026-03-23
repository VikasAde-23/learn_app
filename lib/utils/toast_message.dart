import 'package:flash/flash.dart';
import 'package:flutter/material.dart';
import 'package:learn_app/core/api/service_errors/model/service_error_entity.dart';
import 'package:learn_app/core/api/service_errors/service_errors.dart';
import 'package:learn_app/theme/learn_app_theme.dart';
import 'package:learn_app/utils/learn_app_widgets.dart';

class ToastMessage {
  static showToastMessage({
    required BuildContext context,
    required String message,
    int seconds = 3,
  }) {
    showFlash(
      context: context,
      duration: Duration(seconds: seconds),
      persistent: true,
      builder: (BuildContext buildContext, controller) {
        return FlashBar(
          controller: controller,
          backgroundColor: whiteColor,
          showProgressIndicator: false,
          behavior: FlashBehavior.fixed,
          position: FlashPosition.top,
          content: Center(child: _buildText(context, message, blackGreyColor)),
        );
      },
    );
  }

  static _buildText(BuildContext context, String text, Color color) {
    return GenericTextWithStyle(
      text: text,
      textStyle: Theme.of(
        context,
      ).textTheme.headlineMedium!.copyWith(color: color),
    );
  }

  static showToastMessageWithUpdate({
    required BuildContext context,
    required VoidCallback onPress,
    required String successStatus,
    required String message,
    String updateORRegisterText = '',
    required bool isSuccessToast,
    required Widget leadingIcon,
    Duration duration = const Duration(seconds: 3),
  }) {
    showFlash(
      context: context,
      duration: duration,
      persistent: true,
      builder: (BuildContext buildContext, controller) {
        return FlashBar(
          controller: controller,
          behavior: FlashBehavior.fixed,
          position: FlashPosition.top,
          // barrierBlur: 0,
          // boxShadows: kElevationToShadow[8],
          // onTap: () => controller.dismiss(),
          forwardAnimationCurve: Curves.easeInCirc,
          reverseAnimationCurve: Curves.bounceIn,
          content: Padding(
            padding: const EdgeInsets.symmetric(vertical: 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSuccessText(context, successStatus, headLine1Color),
                _buildText(context, message, headLine1Color),
              ],
            ),
          ),
          indicatorColor: isSuccessToast ? headLine2Color : redColor,
          icon: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0),
            child: leadingIcon,
          ),
          primaryAction: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton(
                onPressed: onPress,
                child: _buildText(
                  context,
                  updateORRegisterText,
                  headLine2Color,
                ),
              ),
              Container(width: 1, color: priceBorderColor),
              TextButton(
                onPressed: () => controller.dismiss(),
                child: _buildText(context, 'CLOSE', headLine1Color),
              ),
            ],
          ),
        );
      },
    );
  }

  static showFailureToastMessage({required BuildContext context}) {
    ServiceErrorsEntity serviceErrorsEntity = getServiceError();
    String _errorMessage = serviceErrorsEntity.description;
    String _errorType = serviceErrorsEntity.type;
    if (_errorMessage.isEmpty) {
      _errorMessage = serviceErrorsEntity.message;
    } else if (_errorType.isEmpty) {
      _errorType = serviceErrorsEntity.message;
    }
    showToastMessageWithUpdate(
      context: context,
      leadingIcon: Icon(Icons.error, color: redColor, size: 30),
      message: _errorMessage.toUpperCase(),
      isSuccessToast: false,
      onPress: () {
        Navigator.pop(context);
      },
      successStatus: _errorType,
    );
  }

  static _buildSuccessText(BuildContext context, String text, Color color) {
    return GenericTextWithStyle(
      text: text,
      textStyle: Theme.of(
        context,
      ).textTheme.headlineMedium!.copyWith(color: color),
    );
  }

  static showSuccessToastMessage({
    required BuildContext context,
    required String description,
  }) {
    showFlash(
      context: context,
      duration: const Duration(seconds: 3),
      persistent: true,
      builder: (BuildContext buildContext, controller) {
        return FlashBar(
          controller: controller,

          behavior: FlashBehavior.fixed,
          position: FlashPosition.top,
          backgroundColor: whiteColor,
          shouldIconPulse: false,

          indicatorColor: headLine2Color,

          content: Padding(
            padding: const EdgeInsets.symmetric(vertical: 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSuccessText(context, 'SUCCESS', headLine1Color),
                _buildText(context, description.toUpperCase(), headLine1Color),
              ],
            ),
          ),

          icon: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Icon(Icons.check_circle, size: 30, color: headLine2Color),
          ),
        );
      },
    );
  }
}
