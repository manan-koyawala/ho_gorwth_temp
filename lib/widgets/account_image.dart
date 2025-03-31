// import 'dart:io';

// import 'package:udemy_x_ho_growth/utilities/package_export.dart';

// class AccountImage extends StatelessWidget with utils {
//   const AccountImage(
//       {super.key,
//       required this.height,
//       required this.showEditIcon,
//       this.onTap,
//       File? imageFile,
//       String? imagePath,
//       String? imageUrl,
//       ImageProvider<Object>? image});
//   final double height;
//   final bool showEditIcon;
//   final VoidCallback? onTap;

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         Stack(
//           children: [
//             Container(
//               height: height,
//               width: height,
//               decoration: BoxDecoration(
//                   borderRadius: radius(height),
//                   border: Border.all(
//                     color: theme.brightness == Brightness.light
//                         ? Colors.grey.shade200
//                         : CustomColors.greyDark,
//                     width: 5,
//                   )),
//               child: Icon(
//                 Icons.person,
//                 color: theme.brightness == Brightness.light
//                     ? Colors.grey.shade200
//                     : CustomColors.greyDark,
//                 size: height - 50,
//               ),
//             ),
//             showEditIcon
//                 ? Positioned(
//                     right: 5,
//                     bottom: 5,
//                     child: ClickEffect(
//                       borderRadius: radius(35),
//                       backgroundColor: Colors.white54,
//                       onTap: onTap,
//                       child: Container(
//                         height: 35,
//                         width: 35,
//                         decoration: BoxDecoration(
//                           color: theme.canvasColor,
//                           borderRadius: radius(35),
//                         ),
//                         child: Icon(
//                           Icons.image,
//                           color: theme.hintColor,
//                           size: 18,
//                         ),
//                       ),
//                     ))
//                 : Container()
//           ],
//         ),
//       ],
//     );
//   }
// }

import 'dart:io';
import 'package:flutter/material.dart';

class AccountImage extends StatelessWidget {
  const AccountImage({
    super.key,
    required this.height,
    required this.showEditIcon,
    this.onTap,
    this.imageFile,
    this.imagePath,
    this.imageUrl,
    this.image,
  });

  final double height;
  final bool showEditIcon;
  final VoidCallback? onTap;
  final File? imageFile;
  final String? imagePath;
  final String? imageUrl;
  final ImageProvider<Object>? image;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    ImageProvider<Object> profileImage;

    if (imageFile != null) {
      profileImage = FileImage(imageFile!);
    } else if (imageUrl != null && imageUrl!.isNotEmpty) {
      profileImage = NetworkImage(imageUrl!);
    } else if (imagePath != null && imagePath!.isNotEmpty) {
      profileImage = AssetImage(imagePath!);
    } else if (image != null) {
      profileImage = image!;
    } else {
      profileImage = const AssetImage('assets/images/default_profile.png');
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Stack(
          children: [
            Container(
              height: height,
              width: height,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: theme.brightness == Brightness.light
                      ? Colors.grey.shade300
                      : Colors.grey.shade700,
                  width: 4,
                ),
                image: DecorationImage(
                  image: profileImage,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            if (showEditIcon)
              Positioned(
                right: 5,
                bottom: 5,
                child: GestureDetector(
                  onTap: onTap,
                  child: Container(
                    height: 35,
                    width: 35,
                    decoration: BoxDecoration(
                      color: theme.canvasColor,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: const Icon(
                      Icons.camera_alt,
                      color: Colors.black54,
                      size: 18,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
