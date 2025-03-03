import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class CachedImageViewer extends StatelessWidget {
  const CachedImageViewer({super.key, required this.image_url});

  final String image_url;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return CachedNetworkImage(
      imageUrl: image_url,
      fit: BoxFit.cover,
      progressIndicatorBuilder: (context, url, progress) {
        return Center(
          child: CircularProgressIndicator(),
        );
      },
      errorWidget: (context, url, error) {
        return Center(
          child: Icon(
            Icons.image_not_supported_outlined,
            color: theme.cardColor,
          ),
        );
      },
    );
  }
}
