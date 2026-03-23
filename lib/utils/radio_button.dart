import 'package:flutter/material.dart';
import 'package:learn_app/common/enums.dart';
import 'package:learn_app/theme/learn_app_theme.dart';

class ClickRadioGroup extends StatefulWidget {
  final Function(PartnersType) onValueChange;
  final bool isFarmer;
  final bool isTrader;

  const ClickRadioGroup({
    Key? key,
    required this.onValueChange,
    this.isFarmer = true,
    this.isTrader = true,
  }) : super(key: key);

  @override
  RadioGroupWidget createState() => RadioGroupWidget();
}

class RadioGroupWidget extends State<ClickRadioGroup> {
  // Group Value for Radio Button.
  int _groupId = 1;

  @override
  void initState() {
    super.initState();
    _groupId = widget.isTrader ? 2 : 1;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Row(
          children: <Widget>[
            InkWell(
              onTap: () {
                _onChangedValue(value: 1);
              },
              child: Row(
                children: [
                  Radio(
                    value: 1,
                    groupValue: _groupId,
                    activeColor: headLine2Color,
                    onChanged: (int? value) {
                      _onChangedValue(value: value!);
                    },
                  ),
                  Text(
                    widget.isFarmer ? "Farmer" : "Buyer",
                    style: Theme.of(context).textTheme.displayMedium!.copyWith(
                      color: _groupId == 1 ? headLine2Color : inActiveText,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16.0),
            InkWell(
              onTap: () {
                _onChangedValue(value: 2);
              },
              child: Row(
                children: [
                  Radio(
                    value: 2,
                    groupValue: _groupId,
                    activeColor: headLine2Color,
                    onChanged: (int? value) {
                      _onChangedValue(value: value!);
                    },
                  ),
                  Text(
                    "Trader",
                    style: Theme.of(context).textTheme.displayMedium!.copyWith(
                      color: _groupId == 2 ? headLine2Color : inActiveText,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  void _onChangedValue({int value = 2}) {
    setState(() {
      _groupId = value;
    });
    PartnersType _partnersType = PartnersType.traders;
    if (value == 1) {
      if (!widget.isFarmer) {
        _partnersType = PartnersType.buyers;
      } else {
        _partnersType = PartnersType.sellers;
      }
    }
    widget.onValueChange(_partnersType);
  }
}
