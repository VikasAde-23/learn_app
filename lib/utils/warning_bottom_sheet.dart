import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:learn_app/core/size_config/size_config.dart';
import 'package:learn_app/theme/learn_app_theme.dart';
import 'package:learn_app/utils/buttons.dart';
import 'package:learn_app/utils/learn_app_widgets.dart';

getWarningBottomSheet(
  BuildContext context, {
  required VoidCallback onPositiveActionCallBack,
  required VoidCallback onNegativeActionCallBack,
  required String warningHeaderText,
  required String warningContentText,
  bool isComingFrom = false,
}) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (context) => WarningAlertBottomSheet(
      isComingCancel: isComingFrom,
      warningContentText: warningContentText,
      warningHeaderText: warningHeaderText,
      onNoTapCallBack: onNegativeActionCallBack,
      onYesTapCallBack: onPositiveActionCallBack,
    ),
  );
}

class WarningAlertBottomSheet extends StatelessWidget {
  const WarningAlertBottomSheet({
    required this.onNoTapCallBack,
    required this.onYesTapCallBack,
    required this.warningContentText,
    required this.isComingCancel,
    required this.warningHeaderText,
    Key? key,
  }) : super(key: key);

  final VoidCallback onYesTapCallBack;
  final VoidCallback onNoTapCallBack;
  final bool isComingCancel;
  final String warningHeaderText;
  final String warningContentText;

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: SizeConfig.isTablet ? 0.5 : 0.7,
      minChildSize: SizeConfig.isTablet ? 0.5 : 0.7,
      builder: (context, controller) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(14.0)),
        ),
        padding: const EdgeInsets.only(top: 64.0),
        child: Center(
          child: Column(
            children: [
              _buildCancelIcon(context),
              contentSpaceWidget(16),
              _buildCancelWarningContent(context),
              contentSpaceWidget(30),
              _buildCancelButtons(context),
            ],
          ),
        ),
      ),
    );
  }

  _buildCancelIcon(context) {
    return isComingCancel
        ? SizedBox(
            height: 72,
            width: 72,
            child: SvgPicture.asset('assets/images/svg/cancel_bill.svg'),
          )
        : const IgnorePointer();
  }

  _buildCancelWarningContent(context) {
    return Center(
      child: Column(
        children: [
          GenericTextWithStyle(
            text: warningHeaderText,
            textStyle: Theme.of(
              context,
            ).textTheme.headlineMedium!.copyWith(color: headLine1Color),
            textAlign: TextAlign.center,
          ),
          contentSpaceWidget(16),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: SizeConfig.safeBlockHorizontal * 12,
            ),
            child: GenericTextWithStyle(
              text: warningContentText,
              textStyle: Theme.of(
                context,
              ).textTheme.bodyLarge!.copyWith(color: blackGrey),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  _buildCancelButtons(context) {
    return Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          CancelActionButton(
            title: 'No',
            onTap: onNoTapCallBack,
            status: false,
          ),
          CancelActionButton(
            title: 'Yes',
            onTap: onYesTapCallBack,
            status: true,
          ),
        ],
      ),
    );
  }

  Widget contentSpaceWidget(double height) {
    return SizedBox(height: height);
  }
}
