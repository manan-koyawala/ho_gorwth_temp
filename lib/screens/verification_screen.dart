// import 'dart:io';
// import 'package:flutter/material.dart';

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
//     final backgroundColor = isDarkMode ? Colors.black : Colors.grey[200];
//     final containerColor = isDarkMode ? Colors.grey[900] : Colors.white;
//     final textColor = isDarkMode ? Colors.white : Colors.black;
//     final borderColor = isDarkMode ? Colors.white54 : Colors.grey;
//     final buttonColor = Color(0XFFFFCD00);

//     return SafeArea(
//       // Added SafeArea here
//       child: Scaffold(
//         backgroundColor: backgroundColor,
//         body: Center(
//           child: Container(
//             padding: EdgeInsets.all(20),
//             width: MediaQuery.of(context).size.width * 0.9,
//             decoration: BoxDecoration(
//               color: containerColor,
//               borderRadius: BorderRadius.circular(10),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black26,
//                   blurRadius: 10,
//                   spreadRadius: 2,
//                 ),
//               ],
//             ),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Icon(Icons.verified_user, size: 50, color: textColor),
//                 SizedBox(height: 10),
//                 Text(
//                   "Verification",
//                   style: TextStyle(
//                       fontSize: 22,
//                       fontWeight: FontWeight.bold,
//                       color: textColor),
//                 ),
//                 SizedBox(height: 5),
//                 Text(
//                   "Enter the 6-digit code sent to your email",
//                   style: TextStyle(
//                       fontSize: 14, color: textColor.withOpacity(0.7)),
//                   textAlign: TextAlign.center,
//                 ),
//                 SizedBox(height: 30),
//                 buildTextField("New Password", "Enter New Password", true,
//                     textColor, borderColor),
//                 SizedBox(height: 15),
//                 buildTextField("Confirm Password", "Confirm New Password", true,
//                     textColor, borderColor),
//                 SizedBox(height: 15),
//                 buildTextField("Enter OTP", "Enter 6-digit code", false,
//                     textColor, borderColor, TextInputType.number),
//                 SizedBox(height: 15),
//                 Text(
//                   "Please wait 78s before requesting another code",
//                   style: TextStyle(
//                       fontSize: 12, color: textColor.withOpacity(0.6)),
//                 ),
//                 SizedBox(height: 20),
//                 Row(
//                   children: [
//                     Expanded(
//                       child: OutlinedButton(
//                         onPressed: () {
//                           Navigator.pop(context); // Go back to previous screen
//                         },
//                         style: OutlinedButton.styleFrom(
//                           padding: EdgeInsets.symmetric(vertical: 15),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.zero, // Square shape
//                           ),
//                           side: BorderSide(color: Colors.black), // Black border
//                           foregroundColor: Colors.black, // Black text
//                         ),
//                         child: Text("Cancel"),
//                       ),
//                     ),
//                     SizedBox(width: 10),
//                     Expanded(
//                       child: ElevatedButton(
//                         onPressed: () {
//                           // Navigate to the Verification Screen
//                         },
//                         style: ElevatedButton.styleFrom(
//                           minimumSize: Size(double.infinity, 50),
//                           backgroundColor: Color(0xFFFFCD00), // Yellow button
//                           foregroundColor: Colors.black, // Black text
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
//       Color textColor, Color borderColor,
//       [TextInputType keyboardType = TextInputType.text]) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(label,
//             style: TextStyle(fontWeight: FontWeight.bold, color: textColor)),
//         SizedBox(height: 5),
//         TextField(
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
        backgroundColor: backgroundColor,
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.arrow_back, color: textColor),
                SizedBox(height: 30),
                Center(
                  child: Column(
                    children: [
                      Icon(Icons.verified_user, size: 80, color: buttonColor),
                      SizedBox(height: 10),
                      Text(
                        "Verification",
                        style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: textColor),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "Enter the 6-digit code sent to your email",
                        style: TextStyle(
                            fontSize: 14, color: textColor.withOpacity(0.7)),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 30),
                buildTextField("New Password", "Enter New Password", true,
                    textColor, borderColor),
                SizedBox(height: 15),
                buildTextField("Confirm Password", "Confirm New Password", true,
                    textColor, borderColor),
                SizedBox(height: 15),
                buildTextField("Enter OTP", "Enter 6-digit code", false,
                    textColor, borderColor, TextInputType.number),
                SizedBox(height: 15),
                Center(
                  child: Text(
                    "Please wait 78s before requesting another code",
                    style: TextStyle(
                        fontSize: 12, color: textColor.withOpacity(0.6)),
                  ),
                ),
                SizedBox(height: 30),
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
                            borderRadius: BorderRadius.zero, // Square shape
                          ),
                        ),
                        child: Text("Cancel"),
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          minimumSize: Size(double.infinity, 50),
                          backgroundColor: buttonColor,
                          foregroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.zero, // Square shape
                          ),
                        ),
                        child: Text("Continue"),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildTextField(String label, String hint, bool isPassword,
      Color textColor, Color borderColor,
      [TextInputType keyboardType = TextInputType.text]) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TextStyle(fontWeight: FontWeight.bold, color: textColor)),
        SizedBox(height: 5),
        TextField(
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
