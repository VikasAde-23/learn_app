import 'package:clean_framework/clean_framework.dart';
import 'package:flutter/material.dart';
import 'package:learn_app/common/enums.dart';
import 'package:learn_app/common/extensions/mask_number_extension.dart';
import 'package:learn_app/common/features/partners/add_partners/coolies/model/coolies_view_model.dart';
import 'package:learn_app/common/features/partners/ui/list_tile.dart';
import 'package:learn_app/utils/PartySelectionSearchBarTextField.dart';
import 'package:learn_app/utils/floating_action_button.dart';
import 'package:learn_app/utils/learn_app_widgets.dart';
import 'package:learn_app/utils/no_data_available.dart';

class CooliesScreen extends Screen {
  final VoidCallback onTapCallBack;
  final Function(String) onSearchTextChange;
  final CooliesViewModel viewModel;
  final Function(String) onDeletePartner;
  final Function(String id) onEditPartner;

  const CooliesScreen({
    Key? key,
    required this.onTapCallBack,
    required this.onSearchTextChange,
    required this.viewModel,
    required this.onDeletePartner,
    required this.onEditPartner,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildBody(),
      floatingActionButton: _buildFabButton(),
    );
  }

  Widget _buildBody() {
    return SymmetricWidgetPadding(
      child: Column(
        children: [
          _buildSearchBar(),
          ContentSpaceWidget(),
          // list of buyers
          Expanded(
            child: viewModel.coolies.isEmpty
                ? GenericNoDataAvailable()
                : ListView.separated(
                    itemCount: viewModel.coolies.length,
                    separatorBuilder: (context, index) => Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: const Divider(thickness: 1, height: 1),
                    ),
                    itemBuilder: (context, index) {
                      final item = viewModel.coolies[index];
                      return CardListTile(
                        name: item.fullName,
                        address: item.addressLine1,
                        mobileNumber: item.mobileNumber.toMaskedNumber(),
                        vehicleNumber: "",
                        partnerId: index + 1,
                        partnerType: PartnerType.coolie,
                        profileUrl: item.profilePic.path,
                        isPartnerCreate: true,
                        cardTapCallBack: (id) {
                          onEditPartner(item.id);
                        },
                        onDeletePartnerCallback: (id) {
                          onDeletePartner(item.id);
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return SearchBarTextField(
      hintText: 'Search by Name / Mobile',
      onChangedCallBack: (val) {
        onSearchTextChange(val);
      },
    );
  }

  Widget _buildFabButton() {
    return PriceInBasicFloatingActionButton(onTapCallBack: onTapCallBack);
  }
}
