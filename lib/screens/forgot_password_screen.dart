// import 'package:flutter/material.dart';
// import 'package:udemy_x_ho_growth/screens/verification_screen.dart';
// import 'package:udemy_x_ho_growth/utilities/custom/custom_images.dart';

// class ForgotPasswordScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final textColor = theme.textTheme.bodyLarge?.color;
//     final isDarkMode = theme.brightness == Brightness.dark;
//     final borderColor = isDarkMode ? Colors.white : Colors.black;

//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Forgot Password"),
//         backgroundColor: theme.canvasColor,
//       ),
//       backgroundColor: theme.canvasColor,
//       body: SingleChildScrollView(
//         padding: EdgeInsets.all(20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//              Center(
//                 child: Image.asset(
//                   CustomImages.forgetpassword_asset, // Login asset image
//                   height: 150,
//                 ),
//               ),
//             SizedBox(height: 20),
//             Text(
//               "Enter the email address associated with your HoGrowth account",
//               style: TextStyle(fontSize: 16, color: textColor),
//               textAlign: TextAlign.center,
//             ),
//             SizedBox(height: 20),
//             buildTextField(
//                 "Email ID", "Enter Email ID", false, textColor, borderColor),
//             SizedBox(height: 20),
//             Row(
//               children: [
//                 Expanded(
//                   child: OutlinedButton(
//                     onPressed: () => Navigator.pop(context),
//                     style: OutlinedButton.styleFrom(
//                       padding: EdgeInsets.symmetric(vertical: 10),
//                       side: BorderSide(color: borderColor),
//                       foregroundColor: borderColor,
//                       shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.zero),
//                     ),
//                     child: Text("Cancel"),
//                   ),
//                 ),
//                 SizedBox(width: 10),
//                 Expanded(
//                   child: ElevatedButton(
//                     onPressed: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                             builder: (context) => VerificationScreen()),
//                       );
//                     },
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Color(0xFFFFCD00),
//                       foregroundColor: Colors.black,
//                       shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.zero),
//                     ),
//                     child: Text("Continue"),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget buildTextField(String label, String hint, bool isPassword,
//       Color? textColor, Color borderColor) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(label, style: TextStyle(fontWeight: FontWeight.bold)),
//         SizedBox(height: 5),
//         TextField(
//           obscureText: isPassword,
//           decoration: InputDecoration(
//             hintText: hint,
//             hintStyle: TextStyle(color: textColor?.withOpacity(0.6)),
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
import 'package:udemy_x_ho_growth/screens/verification_screen.dart';
import 'package:udemy_x_ho_growth/utilities/custom/custom_images.dart';

class ForgotPasswordScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textColor = theme.textTheme.bodyLarge?.color;
    final isDarkMode = theme.brightness == Brightness.dark;
    final borderColor = isDarkMode ? Colors.white : Colors.black;

    return SafeArea(
      child: Scaffold(  
        appBar: AppBar(
          title: Text("Forgot Password"),
          backgroundColor: theme.canvasColor,
        ),
        backgroundColor: theme.canvasColor,
        body: SingleChildScrollView(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Center(
                child: Image.asset(
                  CustomImages.forgetpassword_asset,
                  height: 150,
                  errorBuilder: (context, error, stackTrace) {
                    return Text("Image not found", style: TextStyle(color: Colors.red));
                  },
                ),
              ),
              SizedBox(height: 20),
              Text(
                "Enter the email address associated with your HoGrowth account",
                style: TextStyle(fontSize: 16, color: textColor),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20),
              buildTextField("Email ID", "Enter Email ID", false, textColor, borderColor),
              SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 10),
                        side: BorderSide(color: borderColor),
                        foregroundColor: borderColor,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                      ),
                      child: Text("Cancel"),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => VerificationScreen()),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFFFFCD00),
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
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
    );
  }

  Widget buildTextField(String label, String hint, bool isPassword, Color? textColor, Color borderColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontWeight: FontWeight.bold)),
        SizedBox(height: 5),
        TextField(
          obscureText: isPassword,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: textColor?.withOpacity(0.6)),
            border: OutlineInputBorder(borderSide: BorderSide(color: borderColor)),
            enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: borderColor)),
            focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: borderColor)),
          ),
          style: TextStyle(color: textColor),
        ),
      ],
    );
  }
}
