import 'package:clean_framework/clean_framework.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:learn_app/common/features/result_screen/model/result_screen_viewmodel.dart';
import 'package:learn_app/core/size_config/size_config.dart';
import 'package:learn_app/theme/learn_app_theme.dart';
import 'package:learn_app/utils/buttons.dart';
import 'package:learn_app/utils/learn_app_bar.dart';
import 'package:learn_app/utils/learn_app_widgets.dart';
import 'package:learn_app/utils/result_primary_card.dart';
import 'package:learn_app/utils/texts.dart';

class ResultScreenScreen extends Screen {
  final ResultScreenViewModel viewModel;
  final VoidCallback onLogout;
  final VoidCallback partnerTapCallback;

  const ResultScreenScreen({
    Key? key,
    required this.viewModel,
    required this.onLogout,
    required this.partnerTapCallback,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return Scaffold(
      appBar: LearnAppBarWithSingleTitle(
        context,
        header: 'Account Details',
        // isBack: true,
      ),
      body: SingleChildScrollView(
        child: ResultPrimaryCard(
          title: 'Credentials',
          isBorderRadius: false,
          isMargin: false,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: partnerTapCallback,
                      child: CircleAvatar(
                        radius: 30,
                        backgroundColor: headLine2Color,
                        child: Icon(Icons.group, color: whiteColor),
                      ),
                    ),
                    TitleText(title: "Partners"),
                    TitleText(title: "Feature"),
                    Divider(),
                  ],
                ),
                ContentSpaceWidget(),
                ContentSpaceWidget(),
                _buildRow('Email', viewModel.email),
                _buildRow('Password', viewModel.password),
                ContentSpaceWidget(),
                ContentSpaceWidget(),
                PrimaryButton(
                  title: "Logout",
                  isWidth: true,
                  color: buttonBgColor,
                  onTap: onLogout,
                ),
                ContentSpaceWidget(),
                ContentSpaceWidget(),
                ContentSpaceWidget(),
                ContentSpaceWidget(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('$label: '),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
