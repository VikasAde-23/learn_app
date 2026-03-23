import 'package:flutter/material.dart';
import 'package:learn_app/common/extensions/mask_number_extension.dart';
import 'package:learn_app/common/extensions/text_field_extensions.dart';
import 'package:learn_app/core/size_config/size_config.dart';
import 'package:learn_app/theme/learn_app_theme.dart';
import 'package:learn_app/utils/learn_app_text_field.dart';
import 'package:learn_app/utils/learn_app_widgets.dart';
import 'package:learn_app/utils/profile_image_capture.dart';
import 'generic_text_field.dart';

class ContactWidget extends StatelessWidget {
  final String mobileNumber;
  final String initialName;
  final String name;
  final String aadhar;
  final String profilePicUrl;
  final Function(TextFieldType, String) onValueChangedUpdate;
  final Function(String) onProfileImageChange;
  final Function()? onTapProfileSearch;
  final bool isShowProfile;
  final bool isMobileEnabled;

  const ContactWidget({
    Key? key,
    required this.onValueChangedUpdate,
    required this.onProfileImageChange,
    this.onTapProfileSearch,
    this.name = '',
    this.initialName = '',
    this.profilePicUrl = '',
    this.aadhar = '',
    this.isShowProfile = true,
    this.isMobileEnabled = true,
    this.mobileNumber = '',
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizeConfig.isTablet ? _tabletView(context) : _phoneView(context);
  }

  _tabletView(BuildContext context) {
    if (isShowProfile) {
      return Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                width: SizeConfig.blockSizeHorizontal * 42.5,
                child: _mobileNumberWidget(context),
              ),
              SizedBox(
                width: SizeConfig.blockSizeHorizontal * 42.5,
                child: _initialsWidget(context),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            // crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Column(
                children: [
                  SizedBox(
                    width: SizeConfig.blockSizeHorizontal * 42.5,
                    child: _nameWidget(context),
                  ),
                  SizedBox(
                    width: SizeConfig.blockSizeHorizontal * 42.5,
                    child: _aadharWidget(context),
                  ),
                ],
              ),
              SizedBox(
                width: SizeConfig.blockSizeHorizontal * 42.5,
                // height: SizeConfig.blockSizeVertical * 26,
                child: _profilePicWidget(context),
              ),
            ],
          ),
        ],
      );
    } else {
      return Column(
        children: [
          _mobileNumberWidget(context),
          _nameWidget(context),
          _aadharWidget(context),
        ],
      );
    }
  }

  _phoneView(BuildContext context) {
    return Column(
      children: [
        _mobileNumberWidget(context),
        (isShowProfile) ? _initialsWidget(context) : const IgnoreWidget(),
        _nameWidget(context),
        _aadharWidget(context),
        (isShowProfile) ? _profilePicWidget(context) : const IgnoreWidget(),
      ],
    );
  }

  _mobileNumberWidget(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Mobile Number*",
            style: Theme.of(context).textTheme.displayMedium!.copyWith(
              color: blackGrey,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12.0),
          onTapProfileSearch != null
              ? GestureDetector(
                  onTap: () => onTapProfileSearch!(),
                  child: BoxContainer(
                    child: Row(
                      children: [
                        Text(
                          mobileNumber,
                          style: Theme.of(
                            context,
                          ).textTheme.bodyLarge!.copyWith(color: blackGrey),
                        ),
                      ],
                    ),
                  ),
                )
              // : GenericTextField(
              //     isEnabled: isMobileEnabled,
              //     textOnChangedValue: (String text) {
              //       onValueChangedUpdate(TextFieldType.phoneNumber, text);
              //     },
              //     textFieldType: TextFieldType.phoneNumber,
              //     textEditingController: isMobileEnabled
              //         ? mobileNumber.toTextController()
              //         : mobileNumber.toMaskedNumber().toTextController(),
              //   ),
              : GenericTextField(
                  isEnabled: isMobileEnabled,
                  isMandate: true,
                  textOnChangedValue: (String text) {
                    onValueChangedUpdate(TextFieldType.phoneNumber, text);
                  },
                  textFieldType: TextFieldType.phoneNumber,
                  textEditingController: isMobileEnabled
                      ? mobileNumber.toTextController()
                      : mobileNumber.toMaskedNumber().toTextController(),
                ),
        ],
      ),
    );
  }

  // _onTapMobileField(BuildContext context) {
  //   showModalBottomSheet(
  //       context: context,
  //       isScrollControlled: true,
  //       backgroundColor: Colors.transparent,
  //       builder: (context) => const GetPartyDetailsFeature()).then((value) {
  //     //todo will fix it
  //     // onValueChangedUpdate();
  //   });
  // }

  _initialsWidget(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 15.0, bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Initials / Short Name*",
            style: Theme.of(context).textTheme.displayMedium!.copyWith(
              color: blackGrey,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12.0),
          GenericTextField(
            textFieldType: TextFieldType.initialName,
            isMandate: true,
            textOnChangedValue: (String text) {
              onValueChangedUpdate(TextFieldType.initialName, text);
            },
            textEditingController: initialName.toTextController(),
          ),
        ],
      ),
    );
  }

  _nameWidget(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 15.0, bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Name*",
            style: Theme.of(context).textTheme.displayMedium!.copyWith(
              color: blackGrey,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12.0),
          GenericTextField(
            textFieldType: TextFieldType.name,
            textOnChangedValue: (String text) {
              onValueChangedUpdate(TextFieldType.name, text);
            },
            textEditingController: name.toTextController(),
          ),
        ],
      ),
    );
  }

  _aadharWidget(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 15.0, bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Aadhar",
            style: Theme.of(context).textTheme.displayMedium!.copyWith(
              color: blackGrey,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12.0),
          GenericTextField(
            textFieldType: TextFieldType.aadhar,
            textOnChangedValue: (String text) {
              onValueChangedUpdate(TextFieldType.aadhar, text);
            },
            textEditingController: aadhar.toTextController(),
          ),
        ],
      ),
    );
  }

  _profilePicWidget(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Profile Picture",
            style: Theme.of(context).textTheme.displayMedium!.copyWith(
              color: blackGrey,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12.0),
          SizedBox(
            height: 105,
            child: BoxContainer(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: SizeConfig.isTablet ? 0 : 24,
                ),
                // child: ProfileImageCapture(
                //   imageUrl: profilePicUrl,
                //   imagePathCallback: (filePath) {
                //     onProfileImageChange(filePath);
                //   },
                // ),
                child: ProfileImageCapture(
                  imageUrl: profilePicUrl, 
                  imagePathCallback: (filePath) {
                    onProfileImageChange(filePath);
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
