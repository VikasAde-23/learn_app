import 'dart:io';

// import "package:christian_picker_image/christian_picker_image.dart";
import 'package:image_picker/image_picker.dart';
import 'package:learn_app/core/api/image_compression/image_compress_api.dart';

class ImagePickerApi {
  late ImagePicker _imagePicker;
  late final ImageCompressionAPI _imageCompressionAPI;

  ImagePickerApi() {
    _imagePicker = ImagePicker();
    _imageCompressionAPI = ImageCompressionAPI();
  }

  ImagePickerApi.withDependencies(
    this._imagePicker,
    this._imageCompressionAPI,
  );

  Future<XFile?> pickImageFromCamera() async {
    final pickedFile = await _imagePicker.pickImage(
      source: ImageSource.camera,
      preferredCameraDevice: CameraDevice.front,
    );
    //Log.d('Pick fromCamera path', '${pickedFile?.path}');
    return pickedFile;
  }

  Future<XFile?> pickImageFromBackCamera() async {
    final pickedFile = await _imagePicker.pickImage(
      source: ImageSource.camera,
      preferredCameraDevice: CameraDevice.rear,
    );
    //Log.d('Pick fromCamera path', '${pickedFile?.path}');
    return pickedFile;
  }

  Future<XFile?> pickImageFromGallery() async {
    final pickedFile = await _imagePicker.pickImage(
      source: ImageSource.gallery,
    );
    return pickedFile;
  }

  Future<XFile?> pickVideoFromCamera(
      {Duration duration = const Duration(minutes: 2)}) async {
    final pickedFile = await _imagePicker.pickVideo(
      source: ImageSource.camera,
      preferredCameraDevice: CameraDevice.rear,
      maxDuration: duration,
    );
    //Log.d('Pick fromCamera path', '${pickedFile?.path}');
    return pickedFile;
  }

  Future<List<String>> pickMultipleImages({
    int maxImages = 2,
  }) async {
    // List<File> pickedImages = await MultiImagePicker.pickImages(
    //   maxImages: maxImages,
    // );
    List<String> getCompressedFileList = [];
    final pickImage = await _imagePicker.pickImage(
      source: ImageSource.gallery,
    );
    if (pickImage != null) {
      getCompressedFileList = await _getCompressedFilesList(
        [File(pickImage.path)],
      );
    }
    return getCompressedFileList;
  }

  Future<List<String>> _getCompressedFilesList(
    List<File> fileList,
  ) async {
    List<String> compressedImagesList = [];
    for (File file in fileList) {
      File compressedFile = await _imageCompressionAPI.getCompressImage(
        file: file,
      );
      compressedImagesList.add(
        compressedFile.path,
      );
    }
    return compressedImagesList;
  }
}
