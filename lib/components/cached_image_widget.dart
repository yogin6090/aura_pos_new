import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustImageWidget extends StatelessWidget {
  final String url;
  final double? height;
  final double? width;
  final BoxFit? fit;
  final Color? color;
  final double? borderRadius;
  final bool usePlaceholderIfUrlEmpty;
  final bool circle;

  const CustImageWidget({
    super.key,
    required this.url,
    this.height,
    this.width,
    this.fit,
    this.color,
    this.borderRadius,
    this.circle = false,
    this.usePlaceholderIfUrlEmpty = true,
  });

  @override
  Widget build(BuildContext context) {
    if (url.isEmpty) {
      return Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: Colors.grey.withOpacity(0.1),
          shape: circle ? BoxShape.circle : BoxShape.rectangle,
          borderRadius: circle ? null : BorderRadius.circular(borderRadius ?? 0),
        ),
        child: Icon(Icons.image_not_supported, size: (height ?? 24) * 0.5, color: Colors.grey),
      );
    }

    Widget imageWidget;

    if (url.startsWith('http')) {
      if (url.endsWith('.svg')) {
        imageWidget = SvgPicture.network(
          url,
          height: height,
          width: width,
          fit: fit ?? BoxFit.contain,
          colorFilter: color != null ? ColorFilter.mode(color!, BlendMode.srcIn) : null,
          placeholderBuilder: (context) => _placeholder(),
        );
      } else {
        imageWidget = CachedNetworkImage(
          imageUrl: url,
          height: height,
          width: width,
          fit: fit,
          color: color,
          placeholder: (context, url) => _placeholder(),
          errorWidget: (context, url, error) => _errorWidget(),
        );
      }
    } else {
      if (url.endsWith('.svg')) {
        imageWidget = SvgPicture.asset(
          url,
          height: height,
          width: width,
          fit: fit ?? BoxFit.contain,
          colorFilter: color != null ? ColorFilter.mode(color!, BlendMode.srcIn) : null,
          placeholderBuilder: (context) => _placeholder(),
        );
      } else {
        imageWidget = Image.asset(
          url,
          height: height,
          width: width,
          fit: fit,
          color: color,
          errorBuilder: (context, error, stackTrace) => _errorWidget(),
        );
      }
    }

    return ClipRRect(
      borderRadius: circle ? BorderRadius.circular(100) : BorderRadius.circular(borderRadius ?? 0),
      child: imageWidget,
    );
  }

  Widget _placeholder() {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: Colors.grey.withOpacity(0.1),
        shape: circle ? BoxShape.circle : BoxShape.rectangle,
      ),
      child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
    );
  }

  Widget _errorWidget() {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: Colors.grey.withOpacity(0.1),
        shape: circle ? BoxShape.circle : BoxShape.rectangle,
      ),
      child: Icon(Icons.error_outline, size: (height ?? 24) * 0.5, color: Colors.grey),
    );
  }
}
