import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:learn_app/core/size_config/size_config.dart';

class CachedNetworkImageWidget extends StatelessWidget {
  final String imageUrl;
  final double? width;
  final double? height;
  final double boarderRadius;

  CachedNetworkImageWidget({
    Key? key,
    required this.imageUrl,
    this.width,
    this.height,
    this.boarderRadius = 50,
  }) : super(key: key);

  final _height = SizeConfig.isTablet ? 60.0 : 50.0;
  final _width = SizeConfig.isTablet ? 60.0 : 50.0;

  @override
  Widget build(BuildContext context) {
    return _networkImage();
  }

  _networkImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(boarderRadius),
      child: CachedNetworkImage(
        imageUrl: imageUrl,
        imageBuilder: (context, imageProvider) => Container(
          decoration: BoxDecoration(
            image: DecorationImage(image: imageProvider, fit: BoxFit.fill),
          ),
          height: height ?? _height,
        ),
        width: width ?? _width,
        placeholder: (context, url) => SizedBox(
          child: const CircularProgressIndicator(),
          height: height ?? _height,
          width: width ?? _width,
        ),
        errorWidget: (context, url, error) => SizedBox(
          child: const Icon(Icons.error),
          height: height ?? _height,
          width: width ?? _width,
        ),
      ),
    );
  }
}

class DefaultUserProfilePic extends StatelessWidget {
  final double? width;
  final double? height;

  const DefaultUserProfilePic({Key? key, this.width, this.height})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      // 'assets/images/user_icon.svg',
      // 'assets/images/user_icon.svg',
      // 'assets/images/user_icon.svg',
      'assets/images/user_icon.svg',
      height: height ?? (SizeConfig.isTablet ? 60 : 50),
      width: width ?? (SizeConfig.isTablet ? 60 : 50),
    );
  }
}
