import 'package:clean_framework/clean_framework.dart';
import 'package:flutter/material.dart';
import 'package:learn_app/common/extensions/text_field_extensions.dart';
import 'package:learn_app/common/features/partners/add_partners/address/model/address_view_model.dart';
import 'package:learn_app/core/size_config/size_config.dart';
import 'package:learn_app/theme/learn_app_theme.dart';
import 'package:learn_app/utils/generic_text_field.dart';
import 'package:learn_app/utils/learn_app_text_field.dart';
import 'package:learn_app/utils/learn_app_widgets.dart';

class AddressScreen extends Screen {
  final Function(TextFieldType, String) onTextChangedValue;
  final VoidCallback onRequestLocationCallBack;
  final AddressViewModel viewModel;

  const AddressScreen({
    Key? key,
    required this.onTextChangedValue,
    required this.onRequestLocationCallBack,
    required this.viewModel,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildAddressWidget(context),
        _buildPinCodeAndState(context: context),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTitle(title: "District", context: context),
            _buildDistrictTextField(),
          ],
        ),
        _buildTitle(
          title: "Street / Village*",
          context: context,
          isRequired: viewModel.isAddressLineRequired,
        ),
        _buildStreetAndVillageTextField(),
      ],
    );
  }

  Widget _buildPinCodeAndState({required BuildContext context}) {
    Widget _widget = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTitle(title: "Pincode", context: context),
        _buildPinCodeTextField(),
        _buildTitle(title: "State", context: context),
        _buildStateTextField(),
      ],
    );

    return _widget;
  }

  Widget _buildSpaceWidget() {
    return const ContentSpaceWidget();
  }

  Widget _buildAddressWidget(BuildContext context) {
    if (SizeConfig.isTablet) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(child: _buildAddressTitle(context)),
          Expanded(child: _buildSelectLocation(context)),
        ],
      );
    } else {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildAddressTitle(context),
          Padding(
            padding: const EdgeInsets.only(top: 10.0),
            child: _buildSelectLocation(context),
          ),
        ],
      );
    }
  }

  Widget _buildSelectLocation(BuildContext context) {
    return TextButton.icon(
      onPressed: () {
        onRequestLocationCallBack();
      },
      icon: Icon(Icons.location_on, color: underLineColor),
      label: _buildCurrentLocationLink(
        title: "Select Current Location",
        context: context,
      ),
    );
  }

  Widget _buildAddressTitle(BuildContext context) {
    TextStyle textStyle = Theme.of(
      context,
    ).textTheme.displayLarge!.copyWith(color: blackGrey);
    if (viewModel.isUserProfile) {
      textStyle = Theme.of(
        context,
      ).textTheme.displaySmall!.copyWith(color: blackGrey);
    }
    return Padding(
      padding: EdgeInsets.only(top: 10.0, bottom: SizeConfig.isTablet ? 15 : 0),
      child: GenericTextWithStyle(
        text: "Address",
        textAlign: TextAlign.start,
        textStyle: textStyle,
      ),
    );
  }

  Widget _buildOnoMandiHeader({
    required BuildContext context,
    required String text,
    bool isStartMark = true,
  }) {
    return _buildSpanText(
      context: context,
      text: text,
      isStarMark: isStartMark,
    );
  }

  Widget _buildSpanText({
    required BuildContext context,
    required String text,
    bool isStarMark = true,
  }) {
    TextStyle _textStyle = Theme.of(context).textTheme.displaySmall!.copyWith(
      color: blackGreyColor,
      fontWeight: FontWeight.w600,
    );
    return Text.rich(
      TextSpan(
        text: '',
        children: <InlineSpan>[
          TextSpan(text: text, style: _textStyle),
          if (isStarMark)
            TextSpan(
              text: '*',
              style: _textStyle.copyWith(color: redColor),
            ),
        ],
      ),
    );
  }

  Widget _buildTitle({
    required String title,
    required BuildContext context,
    bool isRequired = false,
  }) {
    String isMandate = ' *';
    if (!viewModel.isMandate! && !isRequired) {
      isMandate = '';
    }
    return Padding(
      padding: const EdgeInsets.only(top: 15.0, bottom: 15),
      child: GenericTextWithStyle(
        text: title + isMandate,
        textAlign: TextAlign.start,
        textStyle: Theme.of(context).textTheme.displayMedium!.copyWith(
          color: blackGrey,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildCurrentLocationLink({
    required String title,
    required BuildContext context,
  }) {
    TextStyle textStyle = Theme.of(
      context,
    ).textTheme.displayMedium!.copyWith(color: underLineColor);
    if (viewModel.isUserProfile) {
      textStyle = Theme.of(
        context,
      ).textTheme.displaySmall!.copyWith(color: underLineColor);
    }
    return Padding(
      padding: const EdgeInsets.only(top: 15.0, bottom: 15),
      child: GenericTextWithStyle(
        text: title,
        textAlign: TextAlign.start,
        textStyle: textStyle,
      ),
    );
  }

  GenericTextField _buildPinCodeTextField() {
    return GenericTextField(
      isMandate: viewModel.isMandate ?? false,
      textFieldType: TextFieldType.pincode,
      textOnChangedValue: (String value) {
        onTextChangedValue(TextFieldType.pincode, value);
      },
      textEditingController: viewModel.pinCode.toTextController(),
    );
  }

  GenericTextField _buildStateTextField() {
    return GenericTextField(
      isMandate: viewModel.isMandate ?? false,
      textFieldType: TextFieldType.state,
      textOnChangedValue: (String value) {
        onTextChangedValue(TextFieldType.state, value);
      },
      textEditingController: viewModel.state.toTextController(),
    );
  }

  GenericTextField _buildDistrictTextField() {
    return GenericTextField(
      isMandate: viewModel.isMandate ?? false,
      textFieldType: TextFieldType.district,
      textOnChangedValue: (String value) {
        onTextChangedValue(TextFieldType.district, value);
      },
      textEditingController: viewModel.district.toTextController(),
    );
  }

  GenericTextField _buildLandMarkTextField() {
    return GenericTextField(
      isMandate: viewModel.isMandate ?? false,
      textFieldType: TextFieldType.landmark,
      textOnChangedValue: (String value) {
        onTextChangedValue(TextFieldType.landmark, value);
      },
      textEditingController: viewModel.landmark!.toTextController(),
    );
  }

  GenericTextField _buildStreetAndVillageTextField() {
    return GenericTextField(
      isMandate: (viewModel.isAddressLineRequired || viewModel.isMandate!),
      textFieldType: TextFieldType.address,
      textOnChangedValue: (String value) {
        onTextChangedValue(TextFieldType.address, value);
      },
      textEditingController: viewModel.addressLine1.toTextController(),
    );
  }
}
