// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:pin_code_fields/pin_code_fields.dart';
// import 'package:udemy_x_ho_growth/utilities/custom/custom_images.dart';
// import 'package:udemy_x_ho_growth/screens/dashboard_screen.dart';

// class  OtpVerificationScreen extends StatefulWidget {
//   final String email;

//   const  OtpVerificationScreen({Key? key, required this.email})
//       : super(key: key);

//   @override
//   _OTPVerificationScreenState createState() => _OTPVerificationScreenState();
// }

// class _OTPVerificationScreenState extends State< OtpVerificationScreen> {
//   final TextEditingController otpController = TextEditingController();
//   int _secondsRemaining = 90;
//   late Timer _timer;
//   bool _canResend = false;
//   bool _isOTPValid = false;

//   @override
//   void initState() {
//     super.initState();
//     _startCountdown();
//     otpController.addListener(_validateOTP);
//   }

//   void _startCountdown() {
//     setState(() {
//       _secondsRemaining = 90;
//       _canResend = false;
//     });

//     _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
//       if (_secondsRemaining > 0) {
//         setState(() {
//           _secondsRemaining--;
//         });
//       } else {
//         _timer.cancel();
//         setState(() {
//           _canResend = true;
//         });
//       }
//     });
//   }

//   void _validateOTP() {
//     setState(() {
//       _isOTPValid = otpController.text.length == 6;
//     });
//   }

//   void _resendOTP() {
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text("OTP has been resent!")),
//     );
//     _startCountdown(); // Restart timer
//   }

//   String _maskEmail(String email) {
//     final parts = email.split('@');
//     if (parts.length == 2) {
//       final namePart = parts[0];
//       if (namePart.length > 2) {
//         return '${namePart.substring(0, 2)}****@${parts[1]}';
//       }
//     }
//     return email;
//   }

//   @override
//   void dispose() {
//     _timer.cancel();
//     otpController
//         .removeListener(_validateOTP); // Remove listener before disposing
//     otpController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final isDarkMode = theme.brightness == Brightness.dark;
//     final borderColor = isDarkMode ? Colors.white : Colors.black;

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("OTP Verification"),
//         backgroundColor: theme.canvasColor,
//       ),
//       backgroundColor: theme.canvasColor,
//       body: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             Center(
//               child: Image.asset(
//                 CustomImages.otp_asset,
//                 height: 150,
//                 errorBuilder: (context, error, stackTrace) {
//                   return const Text("Image not found",
//                       style: TextStyle(color: Colors.red));
//                 },
//               ),
//             ),
//             const SizedBox(height: 30),
//             const Text(
//               "Verification",
//               style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 8),
//             Text(
//               "Please enter the 6-digit code sent to",
//               textAlign: TextAlign.center,
//               style: TextStyle(color: Colors.grey.shade600),
//             ),
//             Text(
//               _maskEmail(widget.email),
//               style: const TextStyle(fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 30),

//             // OTP Input Field
//             PinCodeTextField(
//               appContext: context,
//               length: 6,
//               controller: otpController,
//               keyboardType: TextInputType.number,
//               textStyle: const TextStyle(fontSize: 20),
//               pinTheme: PinTheme(
//                 shape: PinCodeFieldShape.underline,
//                 fieldHeight: 50,
//                 fieldWidth: 40,
//                 activeFillColor: Colors.white,
//                 activeColor: Colors.black,
//                 inactiveColor: Colors.grey,
//                 selectedColor: const Color(0xFFFFCD00),
//               ),
//               onChanged: (value) => _validateOTP(),
//             ),

//             const SizedBox(height: 10),

//             _canResend
//                 ? GestureDetector(
//                     onTap: _resendOTP,
//                     child: const Text(
//                       "Resend code",
//                       style: TextStyle(
//                         color: Color(0XFFFFCD00),
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   )
//                 : Text(
//                     "Please wait $_secondsRemaining seconds",
//                     style: TextStyle(color: Colors.grey.shade600),
//                   ),

//             const SizedBox(height: 30),

//             Row(
//               children: [
//                 Expanded(
//                   child: OutlinedButton(
//                     onPressed: () => Navigator.pop(context),
//                     style: OutlinedButton.styleFrom(
//                       padding: const EdgeInsets.symmetric(vertical: 10),
//                       side: BorderSide(color: borderColor),
//                       foregroundColor: borderColor,
//                       shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.zero),
//                     ),
//                     child: const Text("Cancel"),
//                   ),
//                 ),
//                 const SizedBox(width: 10),
//                 Expanded(
//                   child: ElevatedButton(
//                     onPressed: _isOTPValid
//                         ? () {
//                             showDialog(
//                               context: context,
//                               builder: (BuildContext context) {
//                                 return AlertDialog(
//                                   title: const Text("OTP Verified"),
//                                   content: const Text(
//                                       "Your OTP has been successfully verified!"),
//                                   actions: [
//                                     TextButton(
//                                       onPressed: () {
//                                         Navigator.pop(context); // Close dialog
//                                         Navigator.pushReplacement(
//                                           context,
//                                           MaterialPageRoute(
//                                             builder: (context) =>
//                                                 const DashboardScreen(),
//                                           ),
//                                         );
//                                       },
//                                       child: const Text("OK"),
//                                     ),
//                                   ],
//                                 );
//                               },
//                             );
//                           }
//                         : null,
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: const Color(0xFFFFCD00),
//                       foregroundColor: Colors.white,
//                       shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.zero),
//                     ),
//                     child: const Text("Continue"),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

//confirm code

// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:pin_code_fields/pin_code_fields.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/otp_verification.dart/otp_verification_bloc.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/otp_verification.dart/otp_verification_event.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/otp_verification.dart/otp_verification_state.dart';
// import 'package:udemy_x_ho_growth/screens/dashboard_screen.dart';
// import 'package:udemy_x_ho_growth/utilities/PackageConstants.dart';
// import 'package:udemy_x_ho_growth/utilities/custom/common_loader.dart';
// import 'package:udemy_x_ho_growth/utilities/custom/common_sharedPreferences.dart';
// import 'package:udemy_x_ho_growth/utilities/custom/custom_images.dart';

// class OtpVerificationScreen extends StatefulWidget {
//   final String email;

//   const OtpVerificationScreen({Key? key, required this.email})
//       : super(key: key);

//   @override
//   _OtpVerificationScreenState createState() => _OtpVerificationScreenState();
// }

// class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
//   final TextEditingController otpController = TextEditingController();
//   int _secondsRemaining = 90;
//   late Timer _timer;
//   bool _canResend = false;
//   bool _isOTPValid = false;

//   @override
//   void initState() {
//     super.initState();
//     _startCountdown();
//     otpController.addListener(_validateOTP);
//   }

//   void _startCountdown() {
//     setState(() {
//       _secondsRemaining = 90;
//       _canResend = false;
//     });

//     _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
//       if (_secondsRemaining > 0) {
//         setState(() {
//           _secondsRemaining--;
//         });
//       } else {
//         _timer.cancel();
//         setState(() {
//           _canResend = true;
//         });
//       }
//     });
//   }

//   void _validateOTP() {
//     setState(() {
//       _isOTPValid = otpController.text.length == 6;
//     });
//   }

//   void _resendOTP() {
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text("OTP has been resent!")),
//     );
//     _startCountdown();
//   }

//   String _maskEmail(String email) {
//     final parts = email.split('@');
//     if (parts.length == 2) {
//       final namePart = parts[0];
//       if (namePart.length > 2) {
//         return '${namePart.substring(0, 2)}****@${parts[1]}';
//       }
//     }
//     return email;
//   }

//   @override
//   void dispose() {
//     _timer.cancel();
//     otpController.removeListener(_validateOTP);
//     otpController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final isDarkMode = theme.brightness == Brightness.dark;
//     final borderColor = isDarkMode ? Colors.white : Colors.black;

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("OTP Verification"),
//         backgroundColor: theme.canvasColor,
//       ),
//       backgroundColor: theme.canvasColor,
//       body: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             Center(
//               child: Image.asset(
//                 CustomImages.otp_asset,
//                 height: 150,
//                 errorBuilder: (context, error, stackTrace) {
//                   return const Text("Image not found",
//                       style: TextStyle(color: Colors.red));
//                 },
//               ),
//             ),
//             const SizedBox(height: 30),
//             const Text(
//               "Verification",
//               style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 8),
//             Text(
//               "Please enter the 6-digit code sent to",
//               textAlign: TextAlign.center,
//               style: TextStyle(color: Colors.grey.shade600),
//             ),
//             Text(
//               _maskEmail(widget.email),
//               style: const TextStyle(fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 30),

//             // OTP Input Field
//             PinCodeTextField(
//               appContext: context,
//               length: 6,
//               controller: otpController,
//               keyboardType: TextInputType.number,
//               textStyle: const TextStyle(fontSize: 20),
//               pinTheme: PinTheme(
//                 shape: PinCodeFieldShape.underline,
//                 fieldHeight: 50,
//                 fieldWidth: 40,
//                 activeFillColor: Colors.white,
//                 activeColor: Colors.black,
//                 inactiveColor: Colors.grey,
//                 selectedColor: const Color(0xFFFFCD00),
//               ),
//               onChanged: (value) => _validateOTP(),
//             ),

//             const SizedBox(height: 10),

//             _canResend
//                 ? GestureDetector(
//                     onTap: _resendOTP,
//                     child: const Text(
//                       "Resend code",
//                       style: TextStyle(
//                         color: Color(0XFFFFCD00),
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   )
//                 : Text(
//                     "Please wait $_secondsRemaining seconds",
//                     style: TextStyle(color: Colors.grey.shade600),
//                   ),

//             const SizedBox(height: 30),

//             BlocConsumer<OtpVerificationBloc, OtpVerificationState>(
//               listener: (context, state) {
//                 if (state is OtpVerificationLoadingState) {
//                   CommonLoader.showLoader();
//                 } else if (state is OtpVerificationErrorState) {
//                   CommonLoader.dismissLoader();
//                   toast(state.errorMessage);
//                 } else if (state is OtpVerificationSuccessState) {
//                   CommonLoader.dismissLoader();
//                   // Save the access token
//                   CommonSharedPreferences.setUserToken(
//                       state.otpVerificationModel.verifiedUser!.access_token);

//                   // Navigate to dashboard on success
//                 }
//               },
//               builder: (context, state) {
//                 return Row(
//                   children: [
//                     Expanded(
//                       child: OutlinedButton(
//                         onPressed: () => Navigator.pop(context),
//                         style: OutlinedButton.styleFrom(
//                           padding: const EdgeInsets.symmetric(vertical: 10),
//                           side: BorderSide(color: borderColor),
//                           foregroundColor: borderColor,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.zero),
//                         ),
//                         child: const Text("Cancel"),
//                       ),
//                     ),
//                     const SizedBox(width: 10),
//                     Expanded(
//                       child: ElevatedButton(
//                         onPressed: _isOTPValid
//                             ? () {
//                                 context.read<OtpVerificationBloc>().add(
//                                       OtpVerificationSubmitEvent(
//                                           otp: otpController.text),
//                                     );
//                               }
//                             : null,
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: const Color(0xFFFFCD00),
//                           foregroundColor: Colors.white,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.zero),
//                         ),
//                         child: const Text("Verify OTP"),
//                       ),
//                     ),
//                   ],
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:pin_code_fields/pin_code_fields.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/otp_verification.dart/otp_verification_bloc.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/otp_verification.dart/otp_verification_event.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/otp_verification.dart/otp_verification_state.dart';
// import 'package:udemy_x_ho_growth/screens/dashboard_screen.dart';
// import 'package:udemy_x_ho_growth/utilities/PackageConstants.dart';
// import 'package:udemy_x_ho_growth/utilities/custom/common_loader.dart';
// import 'package:udemy_x_ho_growth/utilities/custom/common_sharedPreferences.dart';
// import 'package:udemy_x_ho_growth/utilities/custom/custom_images.dart';

// class OtpVerificationScreen extends StatefulWidget {
//   final String email;

//   const OtpVerificationScreen({Key? key, required this.email})
//       : super(key: key);

//   @override
//   _OtpVerificationScreenState createState() => _OtpVerificationScreenState();
// }

// class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
//   final TextEditingController otpController = TextEditingController();
//   int _secondsRemaining = 90;
//   Timer? _timer;
//   bool _canResend = false;

//   @override
//   void initState() {
//     super.initState();
//     _startCountdown();
//   }

//   void _startCountdown() {
//     setState(() {
//       _secondsRemaining = 90;
//       _canResend = false;
//     });

//     _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
//       if (_secondsRemaining > 0) {
//         if (mounted) {
//           setState(() {
//             _secondsRemaining--;
//           });
//         }
//       } else {
//         timer.cancel();
//         if (mounted) {
//           setState(() {
//             _canResend = true;
//           });
//         }
//       }
//     });
//   }

//   void _resendOTP() {
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text("OTP has been resent!")),
//     );
//     _startCountdown();
//   }

//   String _maskEmail(String email) {
//     final parts = email.split('@');
//     if (parts.length == 2) {
//       final namePart = parts[0];
//       if (namePart.length > 2) {
//         return '${namePart.substring(0, 2)}****@${parts[1]}';
//       }
//     }
//     return email;
//   }

//   @override
//   void dispose() {
//     _timer?.cancel();
//     otpController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("OTP Verification"),
//         backgroundColor: theme.canvasColor,
//       ),
//       backgroundColor: theme.canvasColor,
//       body: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             Center(
//               child: Image.asset(
//                 CustomImages.otp_asset,
//                 height: 150,
//                 errorBuilder: (context, error, stackTrace) {
//                   return const Text("Image not found",
//                       style: TextStyle(color: Colors.red));
//                 },
//               ),
//             ),
//             const SizedBox(height: 30),
//             const Text(
//               "Verification",
//               style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 8),
//             Text(
//               "Please enter the 6-digit code sent to",
//               textAlign: TextAlign.center,
//               style: TextStyle(color: Colors.grey.shade600),
//             ),
//             Text(
//               _maskEmail(widget.email),
//               style: const TextStyle(fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 30),
//             PinCodeTextField(
//               appContext: context,
//               length: 6,
//               controller: otpController,
//               keyboardType: TextInputType.number,
//               textStyle: const TextStyle(fontSize: 20),
//               pinTheme: PinTheme(
//                 shape: PinCodeFieldShape.underline,
//                 fieldHeight: 50,
//                 fieldWidth: 40,
//                 activeFillColor: Colors.white,
//                 activeColor: Colors.black,
//                 inactiveColor: Colors.grey,
//                 selectedColor: const Color(0xFFFFCD00),
//               ),
//               onChanged: (value) {},
//             ),
//             const SizedBox(height: 10),
//             _canResend
//                 ? GestureDetector(
//                     onTap: _resendOTP,
//                     child: const Text(
//                       "Resend code",
//                       style: TextStyle(
//                         color: Color(0XFFFFCD00),
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   )
//                 : Text(
//                     "Please wait $_secondsRemaining seconds",
//                     style: TextStyle(color: Colors.grey.shade600),
//                   ),
//             const SizedBox(height: 30),
//             BlocConsumer<OtpVerificationBloc, OtpVerificationState>(
//               listener: (context, state) {
//                 if (state is OtpVerificationLoadingState) {
//                   CommonLoader.showLoader();
//                 } else if (state is OtpVerificationErrorState) {
//                   CommonLoader.dismissLoader();
//                   toast(state.errorMessage);
//                 } else if (state is OtpVerificationSuccessState) {
//                   CommonLoader.dismissLoader();
//                   Navigator.pushReplacement(
//                     context,
//                     MaterialPageRoute(
//                         builder: (context) => const DashboardScreen()),
//                   );
//                 }
//               },
//               builder: (context, state) {
//                 return ElevatedButton(
//                   onPressed: () {
//                     context.read<OtpVerificationBloc>().add(
//                           OtpVerificationSubmitEvent(otp: otpController.text),
//                         );
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: const Color(0xFFFFCD00),
//                     foregroundColor: Colors.white,
//                     shape:
//                         RoundedRectangleBorder(borderRadius: BorderRadius.zero),
//                   ),
//                   child: const Text("Verify OTP"),
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

//currentcode
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/otp_verification.dart/otp_verification_bloc.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/otp_verification.dart/otp_verification_event.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/otp_verification.dart/otp_verification_state.dart';
import 'package:udemy_x_ho_growth/repository/ho_growth_repo.dart';
import 'package:udemy_x_ho_growth/screens/dashboard_screen.dart';
import 'package:udemy_x_ho_growth/utilities/PackageConstants.dart';
import 'package:udemy_x_ho_growth/utilities/custom/common_loader.dart';
import 'package:udemy_x_ho_growth/utilities/custom/common_sharedPreferences.dart';
import 'package:udemy_x_ho_growth/utilities/custom/custom_images.dart';

class OtpVerificationScreen extends StatefulWidget {
  final String email;

  const OtpVerificationScreen({Key? key, required this.email})
      : super(key: key);

  @override
  _OtpVerificationScreenState createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final TextEditingController otpController = TextEditingController();
  int _secondsRemaining = 90;
  Timer? _timer;
  bool _canResend = false;

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  void _startCountdown() {
    setState(() {
      _secondsRemaining = 90;
      _canResend = false;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        if (mounted) {
          setState(() {
            _secondsRemaining--;
          });
        }
      } else {
        timer.cancel();
        if (mounted) {
          setState(() {
            _canResend = true;
          });
        }
      }
    });
  }

  void _resendOTP() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("OTP has been resent!")),
    );
    _startCountdown();
  }

  String _maskEmail(String email) {
    final parts = email.split('@');
    if (parts.length == 2) {
      final namePart = parts[0];
      if (namePart.length > 2) {
        return '${namePart.substring(0, 2)}****@${parts[1]}';
      }
    }
    return email;
  }

  void _showToast(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _printStoredToken() async {
    String? token = await CommonSharedPreferences.getUserToken();
    print("Retrieved Token: $token");
  }

  @override
  void dispose() {
    _timer?.cancel();
    otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("OTP Verification"),
        backgroundColor: theme.canvasColor,
      ),
      backgroundColor: theme.canvasColor,
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(
              child: Image.asset(
                CustomImages.otp_asset,
                height: 150,
                errorBuilder: (context, error, stackTrace) {
                  return const Text("Image not found",
                      style: TextStyle(color: Colors.red));
                },
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              "Verification",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              "Please enter the 6-digit code sent to",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey.shade600),
            ),
            Text(
              _maskEmail(widget.email),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            PinCodeTextField(
              appContext: context,
              length: 6,
              controller: otpController,
              keyboardType: TextInputType.number,
              textStyle: const TextStyle(fontSize: 20),
              pinTheme: PinTheme(
                shape: PinCodeFieldShape.underline,
                fieldHeight: 50,
                fieldWidth: 40,
                activeFillColor: Colors.white,
                activeColor: Colors.black,
                inactiveColor: Colors.grey,
                selectedColor: const Color(0xFFFFCD00),
              ),
              onChanged: (value) {},
            ),
            const SizedBox(height: 10),
            _canResend
                ? GestureDetector(
                    onTap: _resendOTP,
                    child: const Text(
                      "Resend code",
                      style: TextStyle(
                        color: Color(0XFFFFCD00),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  )
                : Text(
                    "Please wait $_secondsRemaining seconds",
                    style: TextStyle(color: Colors.grey.shade600),
                  ),
            const SizedBox(height: 30),
            BlocConsumer<OtpVerificationBloc, OtpVerificationState>(
              listener: (context, state) {
                if (state is OtpVerificationLoadingState) {
                  CommonLoader.showLoader();
                } else if (state is OtpVerificationErrorState) {
                  CommonLoader.dismissLoader();
                  _showToast(state.errorMessage);
                } else if (state is OtpVerificationSuccessState) {
                  CommonLoader.dismissLoader();

                  Repository.updateData();

                  // Navigate to dashboard on success
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const DashboardScreen(),
                    ),
                  );
                }
              },
              builder: (context, state) {
                return ElevatedButton(
                  onPressed: () {
                    if (otpController.text.length == 6) {
                      context.read<OtpVerificationBloc>().add(
                            OtpVerificationSubmitEvent(otp: otpController.text),
                          );
                    } else {
                      _showToast("Please enter a valid 6-digit OTP");
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFFCD00),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text("Verify OTP"),
                );
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
