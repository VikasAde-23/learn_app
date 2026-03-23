import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:learn_app/common/enums.dart';
import 'package:learn_app/common/extensions/bills_extensions.dart';
import 'package:learn_app/common/extensions/mask_number_extension.dart';
import 'package:learn_app/core/size_config/size_config.dart';
import 'package:learn_app/theme/learn_app_theme.dart';
import 'package:learn_app/utils/learn_app_widgets.dart';
import 'dart:convert';

class CardListTile extends StatelessWidget {
  final String name;
  final String address;
  final String mobileNumber;
  final String vehicleNumber;
  final bool isDashBoard;
  final bool isSelected;
  final bool showBillDate;
  final String billDate;
  final bool isAddBill;
  final VoidCallback? onAddBillTap;
  final int partnerId;
  final Function(String)? cardTapCallBack;
  final Function(int)? onDeletePartnerCallback;
  final bool? isPartnerCreate;
  final PartnerType? partnerType;
  final String profileUrl;
  final VoidCallback? onDateChange;
  final bool groupBill;
  final String initialName;

  const CardListTile({
    Key? key,
    required this.vehicleNumber,
    required this.mobileNumber,
    required this.name,
    required this.address,
    this.isDashBoard = false,
    this.isSelected = false,
    this.isAddBill = false,
    this.onAddBillTap,
    this.showBillDate = false,
    this.billDate = '',
    this.partnerId = 0,
    this.partnerType = PartnerType.seller,
    this.cardTapCallBack,
    this.isPartnerCreate = false,
    this.onDeletePartnerCallback,
    this.profileUrl = "",
    this.onDateChange,
    this.groupBill = false,
    this.initialName = '',
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: isPartnerCreate!
              ? MainAxisAlignment.spaceBetween
              : MainAxisAlignment.start,
          children: [
            _getImage(),
            const SizedBox(width: 10),

            // details column
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: _getNameSizedBoxWidth(),
                  child: GenericTextWithStyle(
                    text: name,
                    textStyle: isDashBoard
                        ? Theme.of(context).textTheme.bodyMedium!.copyWith(
                            color: blackGrey,
                            fontWeight: FontWeight.w600,
                          )
                        : Theme.of(
                            context,
                          ).textTheme.displaySmall!.copyWith(color: blackGrey),
                  ),
                ),
                _buildSpace(),

                // dashboard details
                if (isDashBoard)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GenericTextWithStyle(
                        text: _buildDashboardPartyDetails(partnerId.toString()),
                        textStyle: Theme.of(
                          context,
                        ).textTheme.titleSmall!.copyWith(color: greyTextColor),
                      ),
                      _buildSpace(),
                      GenericTextWithStyle(
                        text: mobileNumber.toMaskedNumber(),
                        textStyle: Theme.of(
                          context,
                        ).textTheme.titleSmall!.copyWith(color: greyTextColor),
                      ),
                    ],
                  )
                else
                  _buildText(
                    context,
                    getPartyDetails(
                      getPartyType(partnerType),
                      mobileNumber,
                      partnerId.toString(),
                    ),
                  ),
                _buildSpace(),
                // vehicle number
                (vehicleNumber.isEmpty)
                    ? const IgnoreWidget()
                    : GenericTextWithStyle(
                        text: vehicleNumber,
                        textStyle: Theme.of(
                          context,
                        ).textTheme.bodyLarge!.copyWith(color: headLine2Color),
                      ),

                _buildSpace(),

                // address
                !isDashBoard
                    ? address.isNotEmpty
                          ? SizedBox(
                              width: _getAddressBoxWidget(),
                              child: GenericTextWithStyle(
                                text: address,
                                textStyle: Theme.of(context)
                                    .textTheme
                                    .titleMedium!
                                    .copyWith(color: lightGrey8EColor),
                              ),
                            )
                          : const IgnoreWidget()
                    : const IgnoreWidget(),
              ],
            ),

            SizedBox(width: SizeConfig.isTablet ? 30 : 5),

            // selected icon
            isSelected
                ? Expanded(
                    child: Icon(Icons.check_circle, color: skyBlue11Color),
                  )
                : const IgnorePointer(),

            // add bill
            isAddBill
                ? Expanded(
                    child: GestureDetector(
                      onTap: () => onAddBillTap!(),
                      child: GenericTextWithStyle(
                        text: '+ Add Bill',
                        textStyle: Theme.of(context).textTheme.headlineMedium!
                            .copyWith(color: underLineColor),
                      ),
                    ),
                  )
                : const IgnorePointer(),

            // bill date
            showBillDate && SizeConfig.isTablet
                ? _buildBillDate(context)
                : const IgnoreWidget(),

            // edit delete
            if (isPartnerCreate!)
              Row(
                children: [
                  _buildActionItem(
                    context: context,
                    icon: 'assets/images/svg/lot_edit.svg',
                    voidCallback: () {
                      cardTapCallBack!(partnerId.toString());
                    },
                  ),
                  const SizedBox(width: 15),
                  _buildActionItem(
                    context: context,
                    icon: 'assets/images/svg/delete_icon.svg',
                    voidCallback: () {
                      onDeletePartnerCallback!(partnerId);
                    },
                  ),
                ],
              ),
          ],
        ),

        // mobile bill date
        showBillDate && !SizeConfig.isTablet
            ? _buildBillDate(context)
            : const IgnoreWidget(),
      ],
    );
  }

  // base64 image handler
  Widget _getImage() {
    if (profileUrl.isNotEmpty) {
      try {
        if (profileUrl.length > 50) {
          final bytes = base64Decode(profileUrl);

          return ClipRRect(
            borderRadius: BorderRadius.circular(50),
            child: Image.memory(
              bytes,
              height: SizeConfig.isTablet ? 60 : 50,
              width: SizeConfig.isTablet ? 60 : 50,
              fit: BoxFit.cover,
            ),
          );
        }
      } catch (e) {
        print("IMAGE ERROR: $e");
      }
    }

    // fallback -> initial
    if (initialName.isNotEmpty) {
      return Container(
        height: SizeConfig.isTablet ? 60 : 50,
        width: SizeConfig.isTablet ? 60 : 50,
        decoration: const BoxDecoration(
          color: Colors.blueAccent,
          shape: BoxShape.circle,
        ),
        alignment: Alignment.center,
        child: Text(
          initialName.toUpperCase(),
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: SizeConfig.isTablet ? 22 : 18,
          ),
        ),
      );
    }

    return DefaultUserProfilePic();
  }

  double _getNameSizedBoxWidth() {
    if (SizeConfig.isTablet) {
      if (isDashBoard) {
        return SizeConfig.safeBlockHorizontal * 15;
      } else {
        return showBillDate
            ? SizeConfig.safeBlockHorizontal * 15
            : SizeConfig.safeBlockHorizontal * 50;
      }
    } else {
      return isDashBoard
          ? SizeConfig.safeBlockHorizontal * 30
          : SizeConfig.safeBlockHorizontal * 45;
    }
  }

  double _getAddressBoxWidget() {
    if (SizeConfig.isTablet) {
      return SizeConfig.safeBlockHorizontal * 50;
    }
    return SizeConfig.safeBlockHorizontal * 40;
  }

  Widget _buildSpace() => const SizedBox(height: 1);

  Widget _buildBillDate(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10.0, left: 5),
      child: Column(
        crossAxisAlignment: SizeConfig.isTablet
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          _buildHeaderTitle('Bill Date', context),
          InkWell(
            onTap: () {
              if (groupBill) onDateChange!();
            },
            child: Row(
              children: [
                Padding(
                  padding: EdgeInsets.only(right: 5.0),
                  child: Icon(Icons.date_range, color: dateColor),
                ),
                SizeConfig.isTablet
                    ? _buildSubTitle(billDate, context)
                    : SizedBox(
                        width: SizeConfig.safeBlockHorizontal * 30,
                        child: _buildSubTitle(billDate, context),
                      ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderTitle(String text, BuildContext context) {
    return Text(
      text,
      style: Theme.of(context).textTheme.bodyLarge!.copyWith(color: greyColor),
    );
  }

  Widget _buildSubTitle(String text, BuildContext context) {
    return Text(
      text,
      style: Theme.of(
        context,
      ).textTheme.headlineMedium!.copyWith(color: blackGrey),
    );
  }

  String _buildDashboardPartyDetails(String partnerId) {
    return getPartyType(partnerType) + ' - ' + partnerId;
  }

  Widget _buildActionItem({
    required BuildContext context,
    required String icon,
    required GestureTapCallback? voidCallback,
  }) {
    return GestureDetector(
      onTap: voidCallback,
      child: SizeConfig.isTablet
          ? SvgPicture.asset(icon, width: 40, height: 40)
          : SvgPicture.asset(icon, width: 28, height: 28),
    );
  }

  Widget _buildText(BuildContext context, String text) {
    return GenericTextWithStyle(
      text: text,
      textStyle: Theme.of(
        context,
      ).textTheme.bodyLarge!.copyWith(color: greyTextColor),
    );
  }
}
