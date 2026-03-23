// import 'dart:io';

// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:learn_app/theme/learn_app_theme.dart';
// import 'package:learn_app/utils/cached_network_image.dart';
// import 'package:ono_click/src/mos_products/ono_click/common/enums/enums.dart';
// import 'package:ono_click/src/mos_products/ono_click/core/api/generic_image_picker/generic_image_picker.dart';
// import 'package:ono_click/src/mos_products/ono_click/core/api/language_preference/static_locale_keys.dart';
// import 'package:ono_click/src/mos_products/ono_click/extensions/localization_extension.dart';
// import 'package:ono_click/src/mos_products/ono_click/ui_utils/cached_network_image.dart';
// import 'package:ono_click/src/mos_products/ono_click/ui_utils/click_loader.dart';
// import 'package:ono_click/src/theme/mos_theme.dart';

// class ProfileImageCapture extends StatefulWidget {
//   final Function(String) imagePathCallback;
//   final String imageUrl;

//   const ProfileImageCapture({
//     Key? key,
//     required this.imagePathCallback,
//     this.imageUrl = '',
//   }) : super(key: key);

//   @override
//   _ProfileImageCaptureState createState() => _ProfileImageCaptureState();
// }

// class _ProfileImageCaptureState extends State<ProfileImageCapture> {
//   late GenericImagePickerAPI _genericImagePickerAPI;

//   String _profileImage = '';

//   @override
//   void initState() {
//     _genericImagePickerAPI = GenericImagePickerAPI();
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         _getProfile(),
//         Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             GestureDetector(
//               onTap: () => _onTapCamera(),
//               child: Text(
//                 StaticLocaleKeys.takeAPhoto.getValue(),
//                 style: Theme.of(context)
//                     .textTheme
//                     .headlineMedium!
//                     .copyWith(color: underLineColor),
//               ),
//             ),
//             const SizedBox(
//               height: 15,
//             ),
//             GestureDetector(
//               onTap: () => _onTapGallery(),
//               child: Text(StaticLocaleKeys.chooseFromLibrary.getValue(),
//                   style: Theme.of(context)
//                       .textTheme
//                       .headlineMedium!
//                       .copyWith(color: underLineColor)),
//             )
//           ],
//         )
//       ],
//     );
//   }

//   void _onTapCamera() async {
//     ClickLoader.show(context);
//     File? file = await _genericImagePickerAPI.getImageFromCameraOrGallery(
//         pickImageMode: PickImageMode.camera);
//     ClickLoader.hide(context);
//     if (file != null) {
//       _profileImage = file.path;
//       setState(() {});
//       widget.imagePathCallback(file.path);
//     }
//   }

//   Widget _getProfile() {
//     Widget _widget = SvgPicture.asset(
//       'assets/images/svg/user_icon.svg',
//       height: 70,
//       width: 70,
//     );
//     if (_profileImage.isNotEmpty) {
//       _widget = _getCircleAvatar(
//         child: _getFileImage(),
//       );
//     } else if (widget.imageUrl.isNotEmpty) {
//       _widget = _getCircleAvatar(
//         child: _getNetWorkImage(),
//       );
//     }
//     return _widget;
//   }

//   ClipRRect _getCircleAvatar({required Widget child}) {
//     return ClipRRect(
//       borderRadius: BorderRadius.circular(50),
//       child: child,
//     );
//   }

//   Image _getFileImage() {
//     return Image.file(
//       File(_profileImage),
//       fit: BoxFit.fill,
//       gaplessPlayback: true,
//       height: 70,
//       width: 70,
//     );
//   }

//   Widget _getNetWorkImage() {
//     return CachedNetworkImageWidget(
//       imageUrl: widget.imageUrl,
//       height: 70,
//       width: 70,
//     );
//   }

//   void _onTapGallery() async {
//     ClickLoader.show(context);
//     File? file = await _genericImagePickerAPI.getImageFromCameraOrGallery(
//         pickImageMode: PickImageMode.gallery);
//     ClickLoader.hide(context);
//     if (file != null) {
//       _profileImage = file.path;
//       setState(() {});
//       widget.imagePathCallback(file.path);
//     }
//   }
// }

// new code fine

// import 'dart:io';

// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:learn_app/common/enums.dart';
// import 'package:learn_app/core/api/generic_image_picker/generic_image_picker.dart';
// import 'package:learn_app/theme/learn_app_theme.dart';
// import 'package:learn_app/utils/cached_network_image.dart';
// import 'package:learn_app/utils/ono_loader.dart';

// class ProfileImageCapture extends StatefulWidget {
//   final Function(String) imagePathCallback;
//   final String imageUrl;

//   const ProfileImageCapture({
//     Key? key,
//     required this.imagePathCallback,
//     this.imageUrl = '',
//   }) : super(key: key);

//   @override
//   _ProfileImageCaptureState createState() => _ProfileImageCaptureState();
// }

// class _ProfileImageCaptureState extends State<ProfileImageCapture> {
//   late GenericImagePickerAPI _genericImagePickerAPI;

//   String _profileImage = '';

//   @override
//   void initState() {
//     _genericImagePickerAPI = GenericImagePickerAPI();
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         _getProfile(),
//         Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             GestureDetector(
//               onTap: () => _onTapCamera(),
//               child: Text(
//                 "Take a Photo",
//                 style: Theme.of(context)
//                     .textTheme
//                     .headlineMedium!
//                     .copyWith(color: underLineColor),
//               ),
//             ),
//             const SizedBox(height: 15),
//             GestureDetector(
//               onTap: () => _onTapGallery(),
//               child: Text(
//                 "Choose from Library",
//                 style: Theme.of(context)
//                     .textTheme
//                     .headlineMedium!
//                     .copyWith(color: underLineColor),
//               ),
//             ),
//           ],
//         )
//       ],
//     );
//   }

//   void _onTapCamera() async {
//     OnoLoader.show(context);

//     File? file = await _genericImagePickerAPI.getImageFromCameraOrGallery(
//       pickImageMode: PickImageMode.camera,
//     );

//     OnoLoader.hide(context);

//     if (file != null) {
//       _profileImage = file.path;
//       setState(() {});
//       widget.imagePathCallback(file.path);
//     }
//   }

//   void _onTapGallery() async {
//     OnoLoader.show(context);

//     File? file = await _genericImagePickerAPI.getImageFromCameraOrGallery(
//       pickImageMode: PickImageMode.gallery,
//     );

//     OnoLoader.hide(context);

//     if (file != null) {
//       _profileImage = file.path;
//       setState(() {});
//       widget.imagePathCallback(file.path);
//     }
//   }

//   Widget _getProfile() {
//     Widget widgetProfile = SvgPicture.asset(
//       'assets/images/svg/user_icon.svg',
//       height: 70,
//       width: 70,
//     );

//     if (_profileImage.isNotEmpty) {
//       widgetProfile = _getCircleAvatar(child: _getFileImage());
//     } else if (widget.imageUrl.isNotEmpty) {
//       widgetProfile = _getCircleAvatar(child: _getNetWorkImage());
//     }

//     return widgetProfile;
//   }

//   ClipRRect _getCircleAvatar({required Widget child}) {
//     return ClipRRect(
//       borderRadius: BorderRadius.circular(50),
//       child: child,
//     );
//   }

//   Image _getFileImage() {
//     return Image.file(
//       File(_profileImage),
//       fit: BoxFit.fill,
//       gaplessPlayback: true,
//       height: 70,
//       width: 70,
//     );
//   }

//   Widget _getNetWorkImage() {
//     return CachedNetworkImageWidget(
//       imageUrl: widget.imageUrl,
//       height: 70,
//       width: 70,
//     );
//   }
// }
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:learn_app/common/enums.dart';
import 'package:learn_app/core/api/generic_image_picker/generic_image_picker.dart';
import 'package:learn_app/theme/learn_app_theme.dart';
import 'package:learn_app/utils/cached_network_image.dart';
import 'package:learn_app/utils/ono_loader.dart';

class ProfileImageCapture extends StatefulWidget {
  final Function(String) imagePathCallback;
  final String imageUrl;

  const ProfileImageCapture({
    Key? key,
    required this.imagePathCallback,
    this.imageUrl = '',
  }) : super(key: key);

  @override
  _ProfileImageCaptureState createState() => _ProfileImageCaptureState();
}

class _ProfileImageCaptureState extends State<ProfileImageCapture> {
  late GenericImagePickerAPI _genericImagePickerAPI;

  String _profileImage = '';

  @override
  void initState() {
    _genericImagePickerAPI = GenericImagePickerAPI();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _getProfile(),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: () => _onTapCamera(),
              child: Text(
                "Take a Photo",
                style: Theme.of(
                  context,
                ).textTheme.headlineMedium!.copyWith(color: underLineColor),
              ),
            ),
            const SizedBox(height: 15),
            GestureDetector(
              onTap: () => _onTapGallery(),
              child: Text(
                "Choose from Library",
                style: Theme.of(
                  context,
                ).textTheme.headlineMedium!.copyWith(color: underLineColor),
              ),
            ),
          ],
        ),
      ],
    );
  }

  void _onTapCamera() async {
    OnoLoader.show(context);

    File? file = await _genericImagePickerAPI.getImageFromCameraOrGallery(
      pickImageMode: PickImageMode.camera,
    );

    OnoLoader.hide(context);

    if (file != null) {
      _profileImage = file.path;
      setState(() {});
      widget.imagePathCallback(file.path);
    }
  }

  void _onTapGallery() async {
    OnoLoader.show(context);

    File? file = await _genericImagePickerAPI.getImageFromCameraOrGallery(
      pickImageMode: PickImageMode.gallery,
    );

    OnoLoader.hide(context);

    if (file != null) {
      _profileImage = file.path;
      setState(() {});
      widget.imagePathCallback(file.path);
    }
  }

  Widget _getProfile() {
    Widget widgetProfile = SvgPicture.asset(
      'assets/images/svg/user_icon.svg',
      height: 70,
      width: 70,
    );

    if (_profileImage.isNotEmpty) {
      widgetProfile = _getCircleAvatar(child: _getFileImage());
    }
    // else if (widget.imageUrl.isNotEmpty) {
    //   widgetProfile = _getCircleAvatar(child: _getNetWorkImage());
    // }
    else if (widget.imageUrl.isNotEmpty) {
      if (widget.imageUrl.length > 50) {
        // BASE64 image
        widgetProfile = _getCircleAvatar(
          child: Image.memory(
            base64Decode(widget.imageUrl),
            fit: BoxFit.cover,
            height: 70,
            width: 70,
          ),
        );
      } else {
        // network image
        widgetProfile = _getCircleAvatar(child: _getNetWorkImage());
      }
    }
    return widgetProfile;
  }

  ClipRRect _getCircleAvatar({required Widget child}) {
    return ClipRRect(borderRadius: BorderRadius.circular(50), child: child);
  }

  Image _getFileImage() {
    return Image.file(
      File(_profileImage),
      fit: BoxFit.fill,
      gaplessPlayback: true,
      height: 70,
      width: 70,
    );
  }

  Widget _getNetWorkImage() {
    return CachedNetworkImageWidget(
      imageUrl: widget.imageUrl,
      height: 70,
      width: 70,
    );
  }
}
