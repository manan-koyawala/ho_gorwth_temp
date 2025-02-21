// import 'package:flutter/material.dart';
// import 'package:udemy_x_ho_growth/utilities/custom/custom_images.dart';

// void main() {
//   runApp(MyApp());
// }

// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Verification',
//       theme: ThemeData.light(),
//       darkTheme: ThemeData.dark(),
//       themeMode: ThemeMode.system,
//       home: VerificationScreen(),
//     );
//   }
// }

// class VerificationScreen extends StatefulWidget {
//   @override
//   _VerificationScreenState createState() => _VerificationScreenState();
// }

// class _VerificationScreenState extends State<VerificationScreen> {
//   final TextEditingController newPasswordController = TextEditingController();
//   final TextEditingController confirmPasswordController =
//       TextEditingController();
//   final TextEditingController otpController = TextEditingController();

//   void onSave() {
//     String otp = otpController.text;
//     String newPassword = newPasswordController.text;
//     String confirmPassword = confirmPasswordController.text;

//     if (otp.isEmpty || newPassword.isEmpty || confirmPassword.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Please fill all fields")),
//       );
//       return;
//     }

//     if (newPassword != confirmPassword) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Passwords do not match")),
//       );
//       return;
//     }

//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text("Verification Successful!")),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final isDarkMode = Theme.of(context).brightness == Brightness.dark;
//     final backgroundColor = isDarkMode ? Colors.black : Colors.white;
//     final textColor = isDarkMode ? Colors.white : Colors.black;
//     final borderColor = isDarkMode ? Colors.white54 : Colors.grey;
//     final buttonColor = Color(0XFFFFCD00);

//     return SafeArea(
//       child: Scaffold(
//         backgroundColor: backgroundColor,
//         body: SingleChildScrollView(
//           child: Padding(
//             padding: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 IconButton(
//                   onPressed: () {
//                     Navigator.pop(context);
//                   },
//                   icon: Icon(Icons.arrow_back, color: textColor),
//                 ),
//                 SizedBox(height: 30),
//                 Center(
//                   child: Column(
//                     children: [
//                       // Image.asset(
//                       //   CustomImages.verify_asset, // Corrected usage
//                       //   height: 150, // Adjusted the size properly
//                       // ),
//                       SizedBox(height: 10),
//                       Icon(Icons.verified_user, size: 80, color: buttonColor),
//                       SizedBox(height: 10),
//                       Text(
//                         "Verification",
//                         style: TextStyle(
//                             fontSize: 22,
//                             fontWeight: FontWeight.bold,
//                             color: textColor),
//                       ),
//                       SizedBox(height: 5),
//                       Text(
//                         "Enter the 6-digit code sent to your email",
//                         style: TextStyle(
//                             fontSize: 14, color: textColor.withOpacity(0.7)),
//                         textAlign: TextAlign.center,
//                       ),
//                     ],
//                   ),
//                 ),
//                 SizedBox(height: 30),
//                 buildTextField("New Password", "Enter New Password", true,
//                     textColor, borderColor, newPasswordController),
//                 SizedBox(height: 15),
//                 buildTextField("Confirm Password", "Confirm New Password", true,
//                     textColor, borderColor, confirmPasswordController),
//                 SizedBox(height: 15),
//                 buildTextField("Enter OTP", "Enter 6-digit code", false,
//                     textColor, borderColor, otpController,
//                     keyboardType: TextInputType.number),
//                 SizedBox(height: 15),
//                 Center(
//                   child: Text(
//                     "Please wait 78s before requesting another code",
//                     style: TextStyle(
//                         fontSize: 12, color: textColor.withOpacity(0.6)),
//                   ),
//                 ),
//                 SizedBox(height: 30),
//                 Row(
//                   children: [
//                     Expanded(
//                       child: OutlinedButton(
//                         onPressed: () {
//                           Navigator.pop(context);
//                         },
//                         style: OutlinedButton.styleFrom(
//                           padding: EdgeInsets.symmetric(vertical: 15),
//                           side: BorderSide(color: textColor),
//                           foregroundColor: textColor,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.zero, // Square shape
//                           ),
//                         ),
//                         child: Text("Cancel"),
//                       ),
//                     ),
//                     SizedBox(width: 10),
//                     Expanded(
//                       child: ElevatedButton(
//                         onPressed: onSave,
//                         style: ElevatedButton.styleFrom(
//                           minimumSize: Size(double.infinity, 50),
//                           backgroundColor: buttonColor,
//                           foregroundColor: Colors.black,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.zero, // Square shape
//                           ),
//                         ),
//                         child: Text("Continue"),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget buildTextField(String label, String hint, bool isPassword,
//       Color textColor, Color borderColor, TextEditingController controller,
//       {TextInputType keyboardType = TextInputType.text}) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(label,
//             style: TextStyle(fontWeight: FontWeight.bold, color: textColor)),
//         SizedBox(height: 5),
//         TextField(
//           controller: controller,
//           obscureText: isPassword,
//           keyboardType: keyboardType,
//           decoration: InputDecoration(
//             hintText: hint,
//             hintStyle: TextStyle(color: textColor.withOpacity(0.6)),
//             border:
//                 OutlineInputBorder(borderSide: BorderSide(color: borderColor)),
//             enabledBorder:
//                 OutlineInputBorder(borderSide: BorderSide(color: borderColor)),
//             focusedBorder:
//                 OutlineInputBorder(borderSide: BorderSide(color: borderColor)),
//           ),
//           style: TextStyle(color: textColor),
//         ),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:udemy_x_ho_growth/utilities/custom/custom_images.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Verification',
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: ThemeMode.system,
      home: VerificationScreen(),
    );
  }
}

class VerificationScreen extends StatefulWidget {
  @override
  _VerificationScreenState createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController otpController = TextEditingController();

  void onSave() {
    String otp = otpController.text;
    String newPassword = newPasswordController.text;
    String confirmPassword = confirmPasswordController.text;

    if (otp.isEmpty || newPassword.isEmpty || confirmPassword.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please fill all fields")),
      );
      return;
    }

    if (newPassword != confirmPassword) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Passwords do not match")),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Verification Successful!")),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor = isDarkMode ? Colors.black : Colors.white;
    final textColor = isDarkMode ? Colors.white : Colors.black;
    final borderColor = isDarkMode ? Colors.white54 : Colors.grey;
    final buttonColor = Color(0XFFFFCD00);

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: backgroundColor,
          elevation: 0,
          leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.arrow_back, color: textColor),
          ),
        ),
        backgroundColor: backgroundColor,
        resizeToAvoidBottomInset: true, // Fix for keyboard overflow
        body: SingleChildScrollView(
          // Wrap content in scrollable view
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 10),
                Center(
                  child: Column(
                    children: [
                      Image.asset(
                        CustomImages.verify_asset, // Corrected usage
                        height: 150, // Adjusted the size properly
                      ),
                      SizedBox(height: 15),
                      Text(
                        "Verification",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: textColor,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        "Enter the 6-digit code sent to your email",
                        style: TextStyle(
                          fontSize: 14,
                          color: textColor.withOpacity(0.7),
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 15),
                buildTextField("New Password", "Enter New Password", true,
                    textColor, borderColor, newPasswordController),
                SizedBox(height: 15),
                buildTextField("Confirm Password", "Confirm New Password", true,
                    textColor, borderColor, confirmPasswordController),
                SizedBox(height: 15),
                buildTextField("Enter OTP", "Enter 6-digit code", false,
                    textColor, borderColor, otpController,
                    keyboardType: TextInputType.number),
                SizedBox(height: 15),
                Center(
                  child: Text(
                    "Please wait 78s before requesting another code",
                    style: TextStyle(
                        fontSize: 12, color: textColor.withOpacity(0.6)),
                  ),
                ),
                SizedBox(height: 15),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        style: OutlinedButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: 15),
                          side: BorderSide(color: textColor),
                          foregroundColor: textColor,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.zero),
                        ),
                        child: Text("Cancel"),
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: onSave,
                        style: ElevatedButton.styleFrom(
                          minimumSize: Size(double.infinity, 50),
                          backgroundColor: buttonColor,
                          foregroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.zero),
                        ),
                        child: Text("Continue"),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20), // Extra space at bottom to prevent cutoff
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildTextField(String label, String hint, bool isPassword,
      Color textColor, Color borderColor, TextEditingController controller,
      {TextInputType keyboardType = TextInputType.text}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TextStyle(fontWeight: FontWeight.bold, color: textColor)),
        SizedBox(height: 5),
        TextField(
          controller: controller,
          obscureText: isPassword,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: textColor.withOpacity(0.6)),
            border:
                OutlineInputBorder(borderSide: BorderSide(color: borderColor)),
            enabledBorder:
                OutlineInputBorder(borderSide: BorderSide(color: borderColor)),
            focusedBorder:
                OutlineInputBorder(borderSide: BorderSide(color: borderColor)),
          ),
          style: TextStyle(color: textColor),
        ),
      ],
    );
  }
}
