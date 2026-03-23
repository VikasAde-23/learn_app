import 'package:clean_framework/clean_framework.dart';
import 'package:flutter/material.dart';
import 'package:learn_app/common/features/partners/add_partners/buyers/ui/buyers_feature.dart';
import 'package:learn_app/common/features/partners/add_partners/coolies/ui/coolies_feature.dart';
import 'package:learn_app/common/features/partners/add_partners/sellers%20/ui/sellers_feature.dart';
import 'package:learn_app/common/features/partners/add_partners/transporters/ui/transporters_feature.dart';
import 'package:learn_app/common/features/partners/model/partners_view_model.dart';
import 'package:learn_app/utils/learn_app_bar.dart';
import 'package:learn_app/utils/tabs_widget.dart';

class PartnersScreen extends Screen {
  final PartnersViewModel viewModel;
  final Function(int) onTapSelectedTab;

  const PartnersScreen({
    Key? key,
    required this.viewModel,
    required this.onTapSelectedTab,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: LearnAppBarWithSingleTitle(
        context,
        header: "PartnersScreen",
        isBack: true,
      ),
      body: _builBody(context),
    );
  }

  Widget _builBody(BuildContext context) {
    Widget _buildTabContent() {
      switch (viewModel.selectedTab) {
        case 0:
          return SellersFeature();
        case 1:
          return BuyersFeature();
        case 2:
          return TransportersFeature();
        case 3:
          return CooliesFeature();
        default:
          return Container();
      }
    }

    return Column(
      children: [
        TabWidget(
          selectedTab: viewModel.selectedTab,
          onTapSelectedTab: onTapSelectedTab,
          tabTitles: ['Sellers', 'Buyers', 'Transporters', 'Coolies'],
        ),
        Expanded(child: _buildTabContent()),
      ],
    );
  }
}
