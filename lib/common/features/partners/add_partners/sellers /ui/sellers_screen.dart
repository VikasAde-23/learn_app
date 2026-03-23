import 'package:clean_framework/clean_framework.dart';
import 'package:flutter/material.dart';
import 'package:learn_app/common/enums.dart';
import 'package:learn_app/common/extensions/mask_number_extension.dart';
import 'package:learn_app/common/features/partners/add_partners/sellers%20/model/sellers_view_model.dart';
import 'package:learn_app/common/features/partners/ui/list_tile.dart';
import 'package:learn_app/utils/PartySelectionSearchBarTextField.dart';
import 'package:learn_app/utils/floating_action_button.dart';
import 'package:learn_app/utils/learn_app_widgets.dart';
import 'package:learn_app/utils/no_data_available.dart';

class SellersScreen extends Screen {
  final SellersViewModel viewModel;
  final VoidCallback onTapCallBack;
  final Function(String) onSearchTextChange;
  final Function(String) onDeletePartner;
  final Function(String id) onEditPartner;
  const SellersScreen({
    Key? key,
    required this.viewModel,
    required this.onTapCallBack,
    required this.onSearchTextChange,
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

          Expanded(
            child: viewModel.viewModelcode.isEmpty
                ? GenericNoDataAvailable()
                : ListView.separated(
                    itemCount: viewModel.viewModelcode.length,
                    separatorBuilder: (context, index) => Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: const Divider(thickness: 1, height: 1),
                    ),
                    itemBuilder: (context, index) {
                      final item = viewModel.viewModelcode[index];
                      return CardListTile(
                        name: "${item.initialName} - ${item.fullName}",
                        address: item.addressLine1,
                        mobileNumber: item.mobileNumber.toMaskedNumber(),
                        vehicleNumber: "",
                        partnerId: index + 1,
                        partnerType: PartnerType.seller,
                        profileUrl: item.profilePicUrl,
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
