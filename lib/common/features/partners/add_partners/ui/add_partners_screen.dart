import 'package:clean_framework/clean_framework.dart';
import 'package:flutter/material.dart';
import 'package:learn_app/common/enums.dart';
import 'package:learn_app/common/extensions/bill_settings_extensions.dart';
import 'package:learn_app/common/extensions/date_extensions.dart';
import 'package:learn_app/common/extensions/text_field_extensions.dart';
import 'package:learn_app/common/features/partners/add_partners/address/ui/address_feature.dart';
import 'package:learn_app/common/features/partners/add_partners/model/add_partners_view_model.dart';
import 'package:learn_app/common/functions/form_functions.dart';
import 'package:learn_app/core/size_config/size_config.dart';
import 'package:learn_app/theme/learn_app_theme.dart';
import 'package:learn_app/utils/buttons.dart';
import 'package:learn_app/utils/contact_widget.dart';
import 'package:learn_app/utils/filter_date.dart';
import 'package:learn_app/utils/generic_text_field.dart';
import 'package:learn_app/utils/learn_app_bar.dart';
import 'package:learn_app/utils/learn_app_text_field.dart';
import 'package:learn_app/utils/learn_app_widgets.dart';
import 'package:learn_app/utils/radio_button.dart';
import 'package:learn_app/utils/vehicle_details.dart';

class AddPartnersScreen extends Screen {
  final AddPartnersViewModel viewModel;
  final Function(TextFieldType, String) onValueChangedUpdate;
  final VoidCallback onSaveTapCallBack;
  final Function(String) onProfileImageChange;
  final Function(PartnersType) onUpdatePartnerType;
  final Function(Map) onUpdateSelectedDate;

  AddPartnersScreen({
    Key? key,
    required this.viewModel,
    required this.onSaveTapCallBack,
    required this.onProfileImageChange,
    required this.onValueChangedUpdate,
    required this.onUpdatePartnerType,
    required this.onUpdateSelectedDate,
  }) : super(key: key);
  final GlobalKey<FormState> _formKey = getFormKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(context),
      bottomNavigationBar: _buildBottomBarButton(context),
      body: _buildBody(context),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    return LearnAppBarWithSingleTitle(
      context,
      header: _buildAppBarTitle(
        text: viewModel.isEdit ? 'Edit ' : 'Add ',
        context: context,
      ),
      isBack: true,
    );
  }

  String _buildAppBarTitle({
    String? text = 'Add ',
    required BuildContext context,
  }) {
    String _commonText = text!;
    switch (viewModel.partnersType) {
      case PartnersType.sellers:
        return _commonText + 'Seller';
      case PartnersType.buyers:
        return _commonText + 'Buyer';
      case PartnersType.transporters:
        return _commonText + 'Transporter';
      case PartnersType.traders:
        return _commonText + 'Trader';
      case PartnersType.labors:
        return _commonText + 'Labor';
      case PartnersType.farmers:
        return _commonText + 'Farmer';
      case PartnersType.all:
        return _commonText + 'All';
    }
  }

  BottomBarButton _buildBottomBarButton(context) {
    return BottomBarButton(title: "Save", onTap: () => _validationCheck());
  }

  void _validationCheck() {
    if (getValidationStatus(_formKey)) {
      onSaveTapCallBack();
    }
  }

  Widget _buildBody(BuildContext context) {
    return SymmetricWidgetPadding(
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildSelectType(context),

              ContactWidget(
                mobileNumber: viewModel.mobileNumber,
                isMobileEnabled: true,
                profilePicUrl: viewModel.profilePicUrl,
                aadhar: viewModel.aadharNumber,
                initialName: viewModel.initialName,
                name: viewModel.fullName,
                onProfileImageChange: onProfileImageChange,
                onValueChangedUpdate: onValueChangedUpdate,
                isShowProfile: _getIsShowProfilePic(),
              ),

              (viewModel.partnersType == PartnersType.transporters)
                  ? VehicleDetailsWidget(
                      vehicleNumberOnTextChanged: onValueChangedUpdate,
                      vehicleNumber: viewModel.vehicleNumber,
                      vehicleType: viewModel.vehicleType,
                    )
                  : const IgnoreWidget(),

              _openingBalanceWidget(context),

              const SpaceWidget(),

              AddressFeature(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSelectType(BuildContext context) {
    if ((viewModel.partnersType == PartnersType.buyers ||
        viewModel.partnersType == PartnersType.sellers)) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ContentSpaceWidget(),
          Text(
            "Select Type *",
            style: Theme.of(context).textTheme.displayMedium!.copyWith(
              color: blackGrey,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.start,
          ),
          ClickRadioGroup(
            isFarmer: viewModel.partnersType == PartnersType.sellers,
            isTrader: viewModel.isTrader,
            onValueChange: onUpdatePartnerType,
          ),
        ],
      );
    } else {
      return const IgnoreWidget();
    }
  }

  bool _getIsShowProfilePic() {
    bool _value = true;
    if (viewModel.partnersType == PartnersType.transporters ||
        viewModel.partnersType == PartnersType.labors) {
      _value = false;
    }
    return _value;
  }

  Widget _openingBalanceWidget(BuildContext context) {
    if (viewModel.partnersType != PartnersType.labors) {
      return Padding(
        padding: const EdgeInsets.only(top: 15.0, bottom: 5),
        child: SizeConfig.isTablet
            ? Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildOpeningBalTextField(context),
                  _buildOpeningBalDate(context),
                ],
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  _buildOpeningBalTextField(context),
                  _buildOpeningBalDate(context),
                ],
              ),
      );
    } else {
      return const IgnoreWidget();
    }
  }

  SizedBox _buildOpeningBalTextField(BuildContext context) {
    return SizedBox(
      width: SizeConfig.isTablet
          ? SizeConfig.blockSizeHorizontal * 42.5
          : SizeConfig.screenWidth,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Opening Balance",
            style: Theme.of(context).textTheme.displayMedium!.copyWith(
              color: blackGrey,
              fontWeight: FontWeight.w600,
            ),
          ),
          const ContentSpaceWidget(),
          GenericTextField(
            isEnabled: isFeatureEnable(
              viewModel.dateTime.toString(),
              viewModel.editBillDateSetting.getBillDateDifference(),
            ),
            textFieldType: TextFieldType.openingBalance,
            textOnChangedValue: (String value) {
              onValueChangedUpdate(TextFieldType.openingBalance, value);
            },
            textEditingController: viewModel.openingBalance.toTextController(),
          ),
        ],
      ),
    );
  }

  Widget _buildOpeningBalDate(BuildContext context) {
    return SizedBox(
      width: SizeConfig.isTablet
          ? SizeConfig.blockSizeHorizontal * 42.5
          : SizeConfig.screenWidth,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ContentSpaceWidget(),
          Text(
            "As On Date",
            style: Theme.of(context).textTheme.displayMedium!.copyWith(
              color: blackGrey,
              fontWeight: FontWeight.w600,
            ),
          ),
          const ContentSpaceWidget(),
          Container(
            color: whiteColor,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: DateDisplayWidget(
                dateTimeValue: (Map<dynamic, dynamic> date) {
                  onUpdateSelectedDate(date);
                },
                date: viewModel.dateTime.toPdfDate(),
                type: CalenderType.day,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
