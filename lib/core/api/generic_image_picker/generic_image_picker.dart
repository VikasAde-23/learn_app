import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:learn_app/common/enums.dart';
import 'package:learn_app/core/api/image_compression/image_compress_api.dart';
import 'package:learn_app/core/api/image_picker_api/image_picker_api.dart';
// import 'package:video_compress_v2/video_compress_v2.dart';

class GenericImagePickerAPI {
  ImagePickerApi? _imagePickerApi;

  GenericImagePickerAPI() {
    _imagePickerApi = ImagePickerApi();
  }

  Future<File?> getImageFromBackCamera() async {
    File? file;
    var pickedFile = await _imagePickerApi?.pickImageFromCamera();
    if (pickedFile != null) {
      // file = await _imageCropperApi?.cropSquareImage(
      //     path: pickedFile.path);
      // if(file != null) {
      // file = await ImageCompressionAPI()
      //     .getCompressImage(file: File(pickedFile.path));
      // }
      file = File(pickedFile.path);
    }
    return file;
  }

  Future<File?> getImageFromCameraOrGallery(
      {required PickImageMode pickImageMode}) async {
    File file = File('');
    switch (pickImageMode) {
      case PickImageMode.camera:
        try {
          var pickedFile = await _imagePickerApi?.pickImageFromCamera();
          if (pickedFile != null) {
            // var pickedResponseFile = (await _imageCropperApi
            //     ?.cropImageFromCameraOrGallery(path: pickedFile.path));
            // if (pickedResponseFile != null) {
            //   file = await ImageCompressionAPI()
            //       .getCompressImage(file: File(pickedResponseFile.path));
            // }

            file = await ImageCompressionAPI()
                .getCompressImage(file: File(pickedFile.path));
          }
        } catch (err) {
          // When user denies the permission of camera.
          // TODO: need to explicit call the permission for camera
        }

        break;
      case PickImageMode.gallery:
        try {
          XFile? pickedFile = await _imagePickerApi?.pickImageFromGallery();
          if (pickedFile != null) {
            // var pickedResponseFile = await _imageCropperApi
            //     ?.cropImageFromCameraOrGallery(path: pickedFile.path);
            // if (pickedResponseFile != null) {
            //   file = await ImageCompressionAPI()
            //       .getCompressImage(file: File(pickedResponseFile.path));
            // }
            file = await ImageCompressionAPI()
                .getCompressImage(file: File(pickedFile.path));
          }
        } on PlatformException catch (err) {
          debugPrint(err.toString());
        }
        break;
      case PickImageMode.none:
        break;
    }

    // if (file != null) {
    //   List<int> imageBytes = file.readAsBytesSync();
    //   String imageB64 = base64Encode(imageBytes);
    //   UserInfoAPI.setUserProfilePic(imageB64);
    // }
    return file;
  }

//Todo will look into later
// Future<File?> getVideoFromCamera(
//     {Duration duration = const Duration(minutes: 2)}) async {
//   File? file;
//   var pickedFile =
//       await _imagePickerApi?.pickVideoFromCamera(duration: duration);
//   if (pickedFile != null) {
//     debugPrint(
//         'withOutCompressVideoSize${ImageCompressionUtils.getRollupSize(File(pickedFile.path).lengthSync())}');
//     await VideoCompressV2.setLogLevel(1);
//     MediaInfo? mediaInfo =
//         await showVideoCompressAlertDialog(path: pickedFile.path);
//     if (mediaInfo != null) {
//       file = File(mediaInfo.path!);
//       debugPrint(
//           'withCompressVideoSize${ImageCompressionUtils.getRollupSize(file.lengthSync())}');
//     }
//   }
//   return file;
// }

//Todo will look into later
// Future<String?> getVideoThumbNailFromPath({required String path}) async {
//   final thumbnailFile = await VideoCompressV2.getFileThumbnail(path,
//       quality: 50, // default(100)
//       position: -1 // default(-1)
//       );
//   return thumbnailFile.path;
// }
//Todo will look into later
// Future<String> getVideoThumbNailFromUrl({required String url}) async {
//   Uint8List? bytes = (await NetworkAssetBundle(Uri.parse(url)).load(url))
//       .buffer
//       .asUint8List();
//   final tempDir = await getTemporaryDirectory();
//   File file = await File('${tempDir.path}/image.jpg').create();
//   file.writeAsBytesSync(bytes);
//   final thumbnailFile = await VideoCompressV2.getFileThumbnail(file.path,
//       quality: 50, // default(100)
//       position: -1 // default(-1)
//       );
//   return thumbnailFile.path;
// }
}
