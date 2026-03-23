import 'package:flutter/material.dart';
import 'package:learn_app/common/extensions/text_field_extensions.dart';
import 'package:learn_app/theme/learn_app_theme.dart';
import 'package:learn_app/utils/learn_app_text_field.dart';
import 'package:learn_app/utils/learn_app_widgets.dart';
import 'generic_text_field.dart';

class VehicleDetailsWidget extends StatelessWidget {
  final String? vehicleNumber;
  final String? vehicleType;
  final Function(TextFieldType, String) vehicleNumberOnTextChanged;

  const VehicleDetailsWidget({
    Key? key,
    this.vehicleNumber = '',
    this.vehicleType = '',
    required this.vehicleNumberOnTextChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTitle(title: "Vehicle Number", context: context),
        _buildVehicleNumber(),
        _buildTitle(title: "Vehicle Type", context: context),
        _buildVehicleType(),
      ],
    );
  }

  _buildTitle({required String title, required BuildContext context}) {
    return Padding(
      padding: const EdgeInsets.only(top: 15.0, bottom: 15),
      child: GenericTextWithStyle(
        text: title,
        textAlign: TextAlign.start,
        textStyle: Theme.of(context).textTheme.displayMedium!.copyWith(
          color: blackGrey,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  _buildVehicleNumber() {
    return GenericTextField(
      textOnChangedValue: (String text) {
        vehicleNumberOnTextChanged(TextFieldType.vehicleNumber, text);
      },
      textFieldType: TextFieldType.vehicleNumber,
      textEditingController: vehicleNumber!.toTextController(),
    );
  }

  _buildVehicleType() {
    return GenericTextField(
      textOnChangedValue: (String text) {
        vehicleNumberOnTextChanged(TextFieldType.vehicleType, text);
      },
      textFieldType: TextFieldType.vehicleType,
      textEditingController: vehicleType!.toTextController(),
    );
  }
}
