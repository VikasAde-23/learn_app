import 'dart:io';

import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

import 'image_compression.dart';
import 'image_util.dart';

class ImageCompressionAPI {
  Future<File> getCompressImage({required File file}) async {
    debugPrint(
        'withOutCompressImageSize${ImageCompressionUtils.getRollupSize(file.lengthSync())}');
    File resultFile;
    String size = ImageCompressionUtils.getRollupSize(file.lengthSync());
    List length = size.split('+');
    debugPrint('${length[0]}+${length[1]}');
    double imageSize = double.parse(length[0]);
    if (imageSize > 500 && length[1].toString().toLowerCase().contains('kb')) {
      resultFile = await _compressImage(selectedFile: file);
    } else if (length[1].toString().toLowerCase().contains('mb') ||
        length[1].toString().toLowerCase().contains('gb')) {
      resultFile = await _compressImage(selectedFile: file);
    } else {
      resultFile = file;
    }
    return resultFile;
  }

  _compressImage({required File selectedFile}) async {
    File file;
    final tempDir = await getApplicationDocumentsDirectory();
    CompressObject compressObject = CompressObject(
      imageFile: selectedFile, //image
      path: tempDir.path, //compress to path
      quality: 100, //first compress quality, default 80
      step:
          50, //compress quality step, The bigger the fast, Smaller is more accurate, default 6
    );
    var response = await ImageCompression.compressImage(compressObject);
    file = File(response);
    debugPrint(
        'compressImageSize${ImageCompressionUtils.getRollupSize(file.lengthSync())}');
    return file;
  }
}
