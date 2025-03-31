// import 'package:udemy_x_ho_growth/utilities/package_export.dart';

// class MyProfileScreen extends StatelessWidget
//     with text_with_button, utils, formField {
//   MyProfileScreen({super.key});

//   final formKey = GlobalKey<FormState>();

//   @override
//   Widget build(BuildContext context) {
//     double height = getScreenHeight(context) / 7;

//     final theme = Theme.of(context);
//     return SafeArea(
//       child: Scaffold(
//         backgroundColor: theme.canvasColor,
//         body: Column(
//           children: [
//             CustomAppBar(
//               showBack: true,
//               title: "My Profile",
//             ),
//             sizeH25(),
//             Expanded(
//               child: SingleChildScrollView(
//                 child: CP(
//                   h: 16,
//                   child: Column(
//                     children: [
//                       AccountImage(
//                         height: height,
//                         showEditIcon: true,
//                         onTap: () {},
//                       ),
//                       Form(
//                           key: formKey,
//                           child: Column(
//                             children: [
//                               sizeH25(),
//                               TextFieldTitle(
//                                 label: CustomStrings.full_name,
//                               ),
//                               textFormField(
//                                 context: context,
//                                 hintText: CustomStrings.full_name,
//                                 funValidate: (val) =>
//                                     Validator.fieldRequired(val),
//                                 isborder: false,
//                                 fieldColor: theme.cardColor,
//                                 onClickColor: theme.cardColor,
//                               ),
//                               sizeH25(),
//                               TextFieldTitle(
//                                 label: CustomStrings.gender,
//                               ),
//                               textFormField(
//                                 readOnly: true,
//                                 context: context,
//                                 hintText: CustomStrings.gender,
//                                 funValidate: (val) =>
//                                     Validator.fieldRequired(val),
//                                 isborder: false,
//                                 fieldColor: theme.cardColor,
//                                 onClickColor: theme.cardColor,
//                                 suffixIcon: DropDownIcon(onTap: () {}),
//                               ),
//                               sizeH25(),
//                               TextFieldTitle(
//                                 label: CustomStrings.birth_date,
//                               ),
//                               textFormField(
//                                 readOnly: true,
//                                 context: context,
//                                 hintText: CustomStrings.birth_date,
//                                 funValidate: (val) =>
//                                     Validator.fieldRequired(val),
//                                 isborder: false,
//                                 fieldColor: theme.cardColor,
//                                 onClickColor: theme.cardColor,
//                                 suffixIcon: inkWell(
//                                   onTap: () {},
//                                   child: Icon(
//                                     Icons.date_range,
//                                     color: theme.hintColor,
//                                   ),
//                                 ),
//                               ),
//                               sizeH25(),
//                               TextFieldTitle(
//                                 label: CustomStrings.phone_number,
//                                 isVerified: true,
//                               ),
//                               textFormField(
//                                 context: context,
//                                 hintText: CustomStrings.phone_number,
//                                 funValidate: (val) =>
//                                     Validator.validatePhoneNumber(val),
//                                 isborder: false,
//                                 fieldColor: theme.cardColor,
//                                 onClickColor: theme.cardColor,
//                               ),
//                               sizeH25(),
//                               TextFieldTitle(
//                                 label: CustomStrings.email,
//                                 isVerified: true,
//                               ),
//                               textFormField(
//                                 context: context,
//                                 hintText: CustomStrings.email,
//                                 funValidate: (val) =>
//                                     Validator.validateEmail(val),
//                                 isborder: false,
//                                 fieldColor: theme.cardColor,
//                                 onClickColor: theme.cardColor,
//                               ),
//                               sizeH25(),
//                               TextFieldTitle(
//                                 label: CustomStrings.country,
//                               ),
//                               textFormField(
//                                 readOnly: true,
//                                 context: context,
//                                 hintText: CustomStrings.country,
//                                 funValidate: (val) =>
//                                     Validator.fieldRequired(val),
//                                 isborder: false,
//                                 fieldColor: theme.cardColor,
//                                 onClickColor: theme.cardColor,
//                                 suffixIcon: DropDownIcon(onTap: () {}),
//                               ),
//                               sizeH25(),
//                               TextFieldTitle(
//                                 label: CustomStrings.state,
//                               ),
//                               textFormField(
//                                 readOnly: true,
//                                 context: context,
//                                 hintText: CustomStrings.state,
//                                 funValidate: (val) =>
//                                     Validator.fieldRequired(val),
//                                 isborder: false,
//                                 fieldColor: theme.cardColor,
//                                 onClickColor: theme.cardColor,
//                                 suffixIcon: DropDownIcon(onTap: () {}),
//                               ),
//                               sizeH25(),
//                               TextFieldTitle(
//                                 label: CustomStrings.city,
//                               ),
//                               textFormField(
//                                 readOnly: true,
//                                 context: context,
//                                 hintText: CustomStrings.city,
//                                 funValidate: (val) =>
//                                     Validator.fieldRequired(val),
//                                 isborder: false,
//                                 fieldColor: theme.cardColor,
//                                 onClickColor: theme.cardColor,
//                                 suffixIcon: DropDownIcon(onTap: () {}),
//                               ),
//                               sizeH25(),
//                               TextFieldTitle(
//                                 label: CustomStrings.pincode,
//                                 isMendatory: false,
//                               ),
//                               textFormField(
//                                 context: context,
//                                 hintText: CustomStrings.pincode,
//                                 funValidate: (val) {
//                                   return null;
//                                 },
//                                 isborder: false,
//                                 fieldColor: theme.cardColor,
//                                 onClickColor: theme.cardColor,
//                               ),
//                             ],
//                           ))
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//             CP(
//               v: 16,
//               h: 16,
//               child: ThemeButton(
//                 onTap: () {
//                   if (formKey.currentState!.validate()) {}
//                 },
//                 label: "Save Changes",
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

//running code
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:intl/intl.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/myprofile/my_profile.event.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/myprofile/my_profile_bloc.dart';

// import 'package:udemy_x_ho_growth/controllers/bloc/myprofile/my_profile_state.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/user_profile/user_profile_bloc.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/user_profile/user_profile_state.dart';
// import 'package:udemy_x_ho_growth/utilities/custom/common_loader.dart';
// import 'package:udemy_x_ho_growth/utilities/package_export.dart';

// import '../controllers/bloc/user_profile/user_profile_event.dart';

// class MyProfileScreen extends StatelessWidget
//     with text_with_button, utils, formField {
//   MyProfileScreen({super.key});

//   final formKey = GlobalKey<FormState>();
//   final TextEditingController fullNameController = TextEditingController();
//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController phoneController = TextEditingController();
//   final TextEditingController genderController = TextEditingController();
//   final TextEditingController dobController = TextEditingController();
//   final TextEditingController countryController = TextEditingController();
//   final TextEditingController stateController = TextEditingController();
//   final TextEditingController cityController = TextEditingController();
//   final TextEditingController pincodeController = TextEditingController();

//   @override
//   Widget build(BuildContext context) {
//     double height = getScreenHeight(context) / 7;
//     final theme = Theme.of(context);

//     return BlocConsumer<MyProfileBloc, MyProfileState>(
//       listener: (context, state) {
//         if (state is MyProfileLoadingState) {
//           CommonLoader.showLoader();
//         } else if (state is MyProfileErrorState) {
//           CommonLoader.dismissLoader();
//           toast(state.errorMessage);
//         } else if (state is MyProfileSuccessState) {
//           CommonLoader.dismissLoader();
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text("Profile updated successfully!")),
//           );

//           context.read<UserProfileBloc>().add(UserProfileLoadEvent());

//           Navigator.push(
//             context,
//             MaterialPageRoute(builder: (context) => AccountScreen()),
//           );

//           BlocConsumer<UserProfileBloc, UserProfileState>(
//             listener: (context, state) {
//               if (state is UserProfileErrorState) {
//                 CommonLoader.dismissLoader();
//                 toast(CustomStrings.something_went_wrong);
//                 CommonLogic.onLogout();
//               } else if (state is UserProfileLoadedState) {
//                 CommonLoader.dismissLoader();
//                 printDebug(">>> GGGGGGGGGGGGGGGGGGGGGGGG");

//                 UserProfileModel userProfileModel = state.userProfileModel;

//                 // * set data in pref
//                 CommonSharedPreferences.setUserName(
//                     "${userProfileModel.getMe.firstName} ${userProfileModel.getMe.lastName}");
//                 CommonSharedPreferences.setUserEmail(
//                     userProfileModel.getMe.email);

//                 if (userProfileModel.getMe.userProfile[0].imageUrl.isNotEmpty) {
//                   CommonSharedPreferences.setProfileImgUrl(
//                       userProfileModel.getMe.userProfile[0].imageUrl);
//                   String serverImgName =
//                       userProfileModel.getMe.userProfile[0].imageUrl.substring(
//                     userProfileModel.getMe.userProfile[0].imageUrl
//                             .lastIndexOf("/") +
//                         1,
//                   );

//                   String mainImgName = serverImgName.substring(
//                     serverImgName.lastIndexOf("_") + 1,
//                   );

//                   CommonSharedPreferences.setProfileImgName(mainImgName);
//                 }
//                 CommonSharedPreferences.setMobileVerified(
//                     userProfileModel.getMe.isMobileNumberVerified);
//                 CommonSharedPreferences.setEmailVerified(
//                     userProfileModel.getMe.isVerified);

//                 if (userProfileModel.getMe.userProfile.isNotEmpty) {
//                   CommonSharedPreferences.setUserMobileNumber(
//                       userProfileModel.getMe.userProfile[0].mobileNo);
//                   CommonSharedPreferences.setUserGender(
//                       userProfileModel.getMe.userProfile[0].gender);
//                   if (userProfileModel.getMe.userProfile[0].dob != null) {
//                     CommonSharedPreferences.setUserDOB(DateFormat("dd-MM-yyyy")
//                         .format(userProfileModel.getMe.userProfile[0].dob!));
//                   }
//                 }

//                 if (userProfileModel.getMe.userAddress.isNotEmpty) {
//                   CommonSharedPreferences.setUserAddress(
//                       userProfileModel.getMe.userAddress[0].address);
//                 }

//                 toast(CustomStrings.login_success);
//                 Navigation.pushNamedReplacement(dashboardScreen);
//               }
//             },
//             builder: (context, state) {
//               return const SizedBox.shrink();
//             },
//           ); // Navigate to sign-in screen
//         }
//       },
//       builder: (context, state) {
//         return SafeArea(
//           child: Scaffold(
//             backgroundColor: theme.canvasColor,
//             body: Column(
//               children: [
//                 CustomAppBar(showBack: true, title: "My Profile"),
//                 sizeH25(),
//                 Expanded(
//                   child: SingleChildScrollView(
//                     child: CP(
//                       h: 16,
//                       child: Column(
//                         children: [
//                           AccountImage(
//                             height: height,
//                             showEditIcon: true,
//                             onTap: () {},
//                           ),
//                           Form(
//                             key: formKey,
//                             child: Column(
//                               children: [
//                                 sizeH25(),
//                                 _textField(
//                                     context, fullNameController, "fullName"),
//                                 sizeH25(),
//                                 _dropdownField(context, genderController,
//                                     CustomStrings.gender,
//                                     items: ["MALE", "FEMALE", "OTHER"]),
//                                 sizeH25(),
//                                 _datePickerField(context, dobController,
//                                     CustomStrings.birth_date),
//                                 sizeH25(),
//                                 _textField(context, phoneController,
//                                     CustomStrings.phone_number,
//                                     isVerified: true),
//                                 sizeH25(),
//                                 _textField(context, emailController,
//                                     CustomStrings.email,
//                                     isVerified: true),
//                                 sizeH25(),
//                                 _dropdownField(context, countryController,
//                                     CustomStrings.country,
//                                     items: ["USA", "India", "Canada"]),
//                                 sizeH25(),
//                                 _dropdownField(context, stateController,
//                                     CustomStrings.state, items: [
//                                   "Gujrat",
//                                   "maharashtra",
//                                   "madhya pradesh"
//                                 ]),
//                                 sizeH25(),
//                                 _dropdownField(
//                                     context, cityController, CustomStrings.city,
//                                     items: ["surat", "mumbai", "indor"]),
//                                 sizeH25(),
//                                 _textField(context, pincodeController,
//                                     CustomStrings.pincode,
//                                     isMandatory: false),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//                 CP(
//                   v: 16,
//                   h: 16,
//                   child: ThemeButton(
//                     onTap: () {
//                       if (formKey.currentState!.validate()) {
//                         print(">>> Dispatching UpdateMyProfileEvent");
//                         context.read<MyProfileBloc>().add(UpdateMyProfileEvent(
//                               email: emailController.text,
//                               fullName: fullNameController.text,
//                               gender: genderController.text
//                                   .toUpperCase()
//                                   .trim(), // Convert to uppercase
//                               dob: dobController.text,
//                               mobileNo: phoneController.text,
//                               mobileNoStdCode: "+91",
//                               countryId: countryController.text,
//                               stateId: stateController.text,
//                               cityId: cityController.text,
//                               pincode: pincodeController.text,
//                             ));
//                       }
//                     },
//                     label: "Save Changes",
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   Widget _textField(
//       BuildContext context, TextEditingController controller, String label,
//       {bool isVerified = false, bool isMandatory = true}) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         TextFieldTitle(
//             label: label, isVerified: isVerified, isMendatory: isMandatory),
//         textFormField(
//           controller: controller,
//           context: context,
//           hintText: label,
//           funValidate: isMandatory
//               ? (val) => Validator.fieldRequired(val)
//               : (val) => null,
//           isborder: false,
//           initialValue: '',
//         ),
//       ],
//     );
//   }

//   Widget _dropdownField(
//       BuildContext context, TextEditingController controller, String label,
//       {required List<String> items}) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         TextFieldTitle(label: label),
//         DropdownButtonFormField<String>(
//           value: items.contains(controller.text) ? controller.text : null,
//           decoration: InputDecoration(
//             hintText: label,
//             border: InputBorder.none, // Removed the border
//             filled: false, // Disabled the fill color
//             contentPadding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
//           ),
//           validator: (val) => Validator.fieldRequired(val),
//           onChanged: (value) {
//             if (value != null) {
//               controller.text = value;
//             }
//           },
//           items: items
//               .map((item) => DropdownMenuItem<String>(
//                     value: item,
//                     child: Text(item),
//                   ))
//               .toList(),
//           icon: Icon(Icons.arrow_drop_down, color: Theme.of(context).hintColor),
//         ),
//       ],
//     );
//   }

//   Widget _datePickerField(
//       BuildContext context, TextEditingController controller, String label) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         TextFieldTitle(label: label),
//         TextFormField(
//           controller: controller,
//           readOnly: true,
//           decoration: InputDecoration(
//             hintText: label,
//             border: InputBorder.none, // Removed the black border
//             filled: false, // Disabled the fill color
//             suffixIcon: InkWell(
//               onTap: () async {
//                 DateTime? pickedDate = await showDatePicker(
//                   context: context,
//                   initialDate: DateTime.now(),
//                   firstDate: DateTime(1900),
//                   lastDate: DateTime.now(),
//                 );
//                 if (pickedDate != null) {
//                   controller.text =
//                       "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
//                 }
//               },
//               child: Icon(Icons.date_range, color: Theme.of(context).hintColor),
//             ),
//           ),
//           validator: (val) => Validator.fieldRequired(val),
//         ),
//       ],
//     );
//   }
// }

//correct code

// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:intl/intl.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/myprofile/my_profile.event.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/myprofile/my_profile_bloc.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/user_profile/user_profile_bloc.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/user_profile/user_profile_event.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/user_profile/user_profile_state.dart';
// import 'package:udemy_x_ho_growth/models/user_profile_model.dart';
// import 'package:udemy_x_ho_growth/utilities/package_export.dart';

// class MyProfileScreen extends StatelessWidget {
//   MyProfileScreen({super.key});

//   final formKey = GlobalKey<FormState>();

//   final TextEditingController fullNameController = TextEditingController();
//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController phoneController = TextEditingController();
//   final TextEditingController genderController = TextEditingController();
//   final TextEditingController dobController = TextEditingController();
//   final TextEditingController countryController = TextEditingController();
//   final TextEditingController stateController = TextEditingController();
//   final TextEditingController cityController = TextEditingController();
//   final TextEditingController pincodeController = TextEditingController();

//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (context) => UserProfileBloc()..add(UserProfileLoadEvent()),
//       child: BlocConsumer<UserProfileBloc, UserProfileState>(
//         listener: (context, state) {
//           if (state is UserProfileLoadedState) {
//             _populateProfileData(state.userProfileModel);
//           }
//         },
//         builder: (context, state) {
//           return WillPopScope(
//             onWillPop: () async {
//               // Reload data when navigating back to Profile Screen
//               context.read<UserProfileBloc>().add(UserProfileLoadEvent());
//               return true;
//             },
//             child: SafeArea(
//               child: Scaffold(
//                 backgroundColor: Theme.of(context).canvasColor,
//                 body: Column(
//                   children: [
//                     CustomAppBar(showBack: true, title: "My Profile"),
//                     sizeH25(),
//                     Expanded(
//                       child: SingleChildScrollView(
//                         child: CP(
//                           h: 16,
//                           child: Column(
//                             children: [
//                               AccountImage(
//                                 height: getScreenHeight(context) / 7,
//                                 showEditIcon: true,
//                                 onTap: () {},
//                               ),
//                               _buildProfileForm(context),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                     CP(
//                       v: 16,
//                       h: 16,
//                       child: ThemeButton(
//                         onTap: () {
//                           if (formKey.currentState!.validate()) {
//                             _updateProfile(context);
//                           }
//                         },
//                         label: "Save Changes",
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }

//   void _populateProfileData(UserProfileModel userProfileModel) {
//     fullNameController.text =
//         "${userProfileModel.getMe.firstName} ${userProfileModel.getMe.lastName}";
//     emailController.text = userProfileModel.getMe.email;
//     phoneController.text = userProfileModel.getMe.userProfile[0].mobileNo;
//     genderController.text = userProfileModel.getMe.userProfile[0].gender;

//     if (userProfileModel.getMe.userProfile[0].dob != null) {
//       dobController.text = DateFormat("dd-MM-yyyy")
//           .format(userProfileModel.getMe.userProfile[0].dob!);
//     }

//     if (userProfileModel.getMe.userAddress.isNotEmpty) {
//       countryController.text =
//           userProfileModel.getMe.userAddress[0].country ?? "";
//       stateController.text = userProfileModel.getMe.userAddress[0].state ?? "";
//       cityController.text = userProfileModel.getMe.userAddress[0].city ?? "";
//       pincodeController.text =
//           userProfileModel.getMe.userAddress[0].pincode ?? "";
//     }
//   }

//   void _updateProfile(BuildContext context) {
//     context.read<MyProfileBloc>().add(UpdateMyProfileEvent(
//           email: emailController.text,
//           fullName: fullNameController.text,
//           gender: genderController.text.toUpperCase().trim(),
//           dob: dobController.text,
//           mobileNo: phoneController.text,
//           mobileNoStdCode: "+91",
//           countryId: countryController.text,
//           stateId: stateController.text,
//           cityId: cityController.text,
//           pincode: pincodeController.text,
//         ));
//     Navigator.pushReplacement(
//       context,
//       MaterialPageRoute(builder: (context) => AccountScreen()),
//     );
//   }

//   Widget _buildProfileForm(BuildContext context) {
//     return Form(
//       key: formKey,
//       child: Column(
//         children: [
//           sizeH25(),
//           _textField(context, fullNameController, "Full Name"),
//           sizeH25(),
//           _dropdownField(context, genderController, "Gender",
//               items: ["Male", "Female", "Other"]),
//           sizeH25(),
//           _datePickerField(context, dobController, "Birth Date"),
//           sizeH25(),
//           _textField(context, phoneController, "Phone Number",
//               isVerified: true),
//           sizeH25(),
//           _textField(context, emailController, "Email", isVerified: true),
//           sizeH25(),
//           _dropdownField(context, countryController, "Country",
//               items: ["USA", "India", "Canada"]),
//           sizeH25(),
//           _dropdownField(context, stateController, "State",
//               items: ["Gujarat", "Maharashtra", "Madhya Pradesh"]),
//           sizeH25(),
//           _dropdownField(context, cityController, "City",
//               items: ["Surat", "Mumbai", "Indore"]),
//           sizeH25(),
//           _textField(context, pincodeController, "Pincode", isMandatory: false),
//         ],
//       ),
//     );
//   }

//   Widget sizeH25() {
//     return SizedBox(height: 25);
//   }

//   double getScreenHeight(BuildContext context) {
//     return MediaQuery.of(context).size.height;
//   }

//   Widget _textField(
//       BuildContext context, TextEditingController controller, String label,
//       {bool isVerified = false, bool isMandatory = true}) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         TextFieldTitle(
//             label: label, isVerified: isVerified, isMendatory: isMandatory),
//         TextFormField(
//           controller: controller,
//           decoration: InputDecoration(hintText: label),
//           validator:
//               isMandatory ? (val) => val!.isEmpty ? 'Required' : null : null,
//         ),
//       ],
//     );
//   }

//   Widget _dropdownField(
//       BuildContext context, TextEditingController controller, String label,
//       {required List<String> items}) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         TextFieldTitle(label: label),
//         DropdownButtonFormField<String>(
//           value: items.contains(controller.text) ? controller.text : null,
//           decoration: InputDecoration(hintText: label),
//           validator: (val) => val == null || val.isEmpty ? 'Required' : null,
//           onChanged: (value) {
//             if (value != null) {
//               controller.text = value;
//             }
//           },
//           items: items
//               .map((item) => DropdownMenuItem<String>(
//                     value: item,
//                     child: Text(item),
//                   ))
//               .toList(),
//         ),
//       ],
//     );
//   }

//   Widget _datePickerField(
//       BuildContext context, TextEditingController controller, String label) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         TextFieldTitle(label: label),
//         TextFormField(
//           controller: controller,
//           readOnly: true,
//           decoration: InputDecoration(
//             hintText: label,
//             suffixIcon: InkWell(
//               onTap: () async {
//                 DateTime? pickedDate = await showDatePicker(
//                   context: context,
//                   initialDate: DateTime.now(),
//                   firstDate: DateTime(1900),
//                   lastDate: DateTime.now(),
//                 );
//                 if (pickedDate != null) {
//                   controller.text = DateFormat("dd/MM/yyyy").format(pickedDate);
//                 }
//               },
//               child: Icon(Icons.date_range),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:intl/intl.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/myprofile/my_profile.event.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/myprofile/my_profile_bloc.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/myprofile/my_profile_state.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/user_profile/user_profile_bloc.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/user_profile/user_profile_event.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/user_profile/user_profile_state.dart';
// import 'package:udemy_x_ho_growth/utilities/custom/common_loader.dart';
// import 'package:udemy_x_ho_growth/utilities/package_export.dart';

// class MyProfileScreen extends StatefulWidget {
//   const MyProfileScreen({super.key});

//   @override
//   _MyProfileScreenState createState() => _MyProfileScreenState();
// }

// class _MyProfileScreenState extends State<MyProfileScreen>
//     with text_with_button, utils, formField {
//   final formKey = GlobalKey<FormState>();
//   final TextEditingController fullNameController = TextEditingController();
//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController phoneController = TextEditingController();
//   final TextEditingController genderController = TextEditingController();
//   final TextEditingController dobController = TextEditingController();
//   final TextEditingController countryController = TextEditingController();
//   final TextEditingController stateController = TextEditingController();
//   final TextEditingController cityController = TextEditingController();
//   final TextEditingController pincodeController = TextEditingController();

//   @override
//   void initState() {
//     super.initState();
//     context.read<UserProfileBloc>().add(UserProfileLoadEvent());
//   }

//   @override
//   void didChangeDependencies() {
//     super.didChangeDependencies();
//     context.read<UserProfileBloc>().add(UserProfileLoadEvent());
//   }

//   void _updateProfile(BuildContext context) {
//     if (formKey.currentState!.validate()) {
//       context.read<MyProfileBloc>().add(UpdateMyProfileEvent(
//             email: emailController.text,
//             fullName: fullNameController.text,
//             gender: genderController.text.toUpperCase().trim(),
//             dob: dobController.text,
//             mobileNo: phoneController.text,
//             mobileNoStdCode: "+91",
//             countryId: countryController.text,
//             stateId: stateController.text,
//             cityId: cityController.text,
//             pincode: pincodeController.text,
//           ));
//     }
//   }

//   void _populateUserData(UserProfileModel userProfile) {
//     fullNameController.text =
//         "${userProfile.getMe.firstName} ${userProfile.getMe.lastName}";
//     emailController.text = userProfile.getMe.email;
//     phoneController.text = userProfile.getMe.userProfile[0].mobileNo;
//     genderController.text = userProfile.getMe.userProfile[0].gender;
//     dobController.text = userProfile.getMe.userProfile[0].dob != null
//         ? DateFormat("dd-MM-yyyy").format(userProfile.getMe.userProfile[0].dob!)
//         : "";
//     countryController.text = userProfile.getMe.userAddress[0].country ?? "";
//     stateController.text = userProfile.getMe.userAddress[0].state ?? "";
//     cityController.text = userProfile.getMe.userAddress[0].city ?? "";
//     pincodeController.text = userProfile.getMe.userAddress[0].pincode ?? "";
//   }

//   @override
//   Widget build(BuildContext context) {
//     double height = getScreenHeight(context) / 7;
//     final theme = Theme.of(context);

//     return BlocConsumer<MyProfileBloc, MyProfileState>(
//       listener: (context, state) {
//         if (state is MyProfileLoadingState) {
//           CommonLoader.showLoader();
//         } else if (state is MyProfileErrorState) {
//           CommonLoader.dismissLoader();
//           toast(state.errorMessage);
//         } else if (state is MyProfileSuccessState) {
//           CommonLoader.dismissLoader();
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text("Profile updated successfully!")),
//           );

//           // Reload user profile data
//           context.read<UserProfileBloc>().add(UserProfileLoadEvent());

//           // Wait for data update, then return to previous screen
//           Future.delayed(const Duration(milliseconds: 300), () {
//             Navigator.pop(context); // Go back to MyProfileScreen
//           });
//         }
//       },
//       builder: (context, state) {
//         return BlocBuilder<UserProfileBloc, UserProfileState>(
//           builder: (context, userProfileState) {
//             if (userProfileState is UserProfileLoadedState) {
//               _populateUserData(userProfileState.userProfileModel);
//             }

//             return SafeArea(
//               child: Scaffold(
//                 backgroundColor: theme.canvasColor,
//                 body: Column(
//                   children: [
//                     CustomAppBar(showBack: true, title: "My Profile"),
//                     sizeH25(),
//                     Expanded(
//                       child: SingleChildScrollView(
//                         child: CP(
//                           h: 16,
//                           child: Column(
//                             children: [
//                               AccountImage(
//                                 height: height,
//                                 showEditIcon: true,
//                                 onTap: () {},
//                               ),
//                               Form(
//                                 key: formKey,
//                                 child: Column(
//                                   children: [
//                                     sizeH25(),
//                                     _textField(context, fullNameController,
//                                         "Full Name"),
//                                     sizeH25(),
//                                     _dropdownField(
//                                         context, genderController, "Gender",
//                                         items: ["MALE", "FEMALE", "OTHER"]),
//                                     sizeH25(),
//                                     _datePickerField(
//                                         context, dobController, "Birth Date"),
//                                     sizeH25(),
//                                     _textField(context, phoneController,
//                                         "Phone Number",
//                                         isVerified: true),
//                                     sizeH25(),
//                                     _textField(
//                                         context, emailController, "Email",
//                                         isVerified: true),
//                                     sizeH25(),
//                                     _dropdownField(
//                                         context, countryController, "Country",
//                                         items: ["USA", "India", "Canada"]),
//                                     sizeH25(),
//                                     _dropdownField(
//                                         context, stateController, "State",
//                                         items: [
//                                           "Gujarat",
//                                           "Maharashtra",
//                                           "Madhya Pradesh"
//                                         ]),
//                                     sizeH25(),
//                                     _dropdownField(
//                                         context, cityController, "City",
//                                         items: ["Surat", "Mumbai", "Indore"]),
//                                     sizeH25(),
//                                     _textField(
//                                         context, pincodeController, "Pincode",
//                                         isMandatory: false),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                     CP(
//                       v: 16,
//                       h: 16,
//                       child: ThemeButton(
//                         onTap: () => _updateProfile(context),
//                         label: "Save Changes",
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           },
//         );
//       },
//     );
//   }

//   Widget _textField(
//       BuildContext context, TextEditingController controller, String label,
//       {bool isVerified = false, bool isMandatory = true}) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         TextFieldTitle(
//             label: label, isVerified: isVerified, isMendatory: isMandatory),
//         textFormField(
//           controller: controller,
//           context: context,
//           hintText: label,
//           funValidate: isMandatory
//               ? (val) => Validator.fieldRequired(val)
//               : (val) => null,
//           isborder: false,
//           initialValue: '',
//         ),
//       ],
//     );
//   }
// }

// Widget _dropdownField(
//     BuildContext context, TextEditingController controller, String label,
//     {required List<String> items}) {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       TextFieldTitle(label: label),
//       DropdownButtonFormField<String>(
//         value: items.contains(controller.text) ? controller.text : null,
//         decoration: InputDecoration(
//           hintText: label,
//           border: InputBorder.none,
//         ),
//         validator: (val) => Validator.fieldRequired(val),
//         onChanged: (value) => controller.text = value!,
//         items: items
//             .map((item) =>
//                 DropdownMenuItem<String>(value: item, child: Text(item)))
//             .toList(),
//         icon: Icon(Icons.arrow_drop_down, color: Theme.of(context).hintColor),
//       ),
//     ],
//   );
// }

// Widget _datePickerField(
//     BuildContext context, TextEditingController controller, String label) {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       TextFieldTitle(label: label),
//       TextFormField(
//         controller: controller,
//         readOnly: true,
//         decoration: InputDecoration(
//           hintText: label,
//           suffixIcon: InkWell(
//             onTap: () async {
//               DateTime? pickedDate = await showDatePicker(
//                 context: context,
//                 initialDate: DateTime.now(),
//                 firstDate: DateTime(1900),
//                 lastDate: DateTime.now(),
//               );
//               if (pickedDate != null) {
//                 controller.text = DateFormat("dd/MM/yyyy").format(pickedDate);
//               }
//             },
//             child: Icon(Icons.date_range),
//           ),
//         ),
//       ),
//     ],
//   );
// }

//all work code

// import 'dart:io';

// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:intl/intl.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/myprofile/my_profile.event.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/myprofile/my_profile_bloc.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/myprofile/my_profile_state.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/user_profile/user_profile_bloc.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/user_profile/user_profile_event.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/user_profile/user_profile_state.dart';
// import 'package:udemy_x_ho_growth/utilities/custom/common_loader.dart';
// import 'package:udemy_x_ho_growth/utilities/package_export.dart';

// class MyProfileScreen extends StatefulWidget {
//   const MyProfileScreen({super.key});

//   @override
//   _MyProfileScreenState createState() => _MyProfileScreenState();
// }

// class _MyProfileScreenState extends State<MyProfileScreen>
//     with text_with_button, utils, formField {
//   final formKey = GlobalKey<FormState>();
//   final TextEditingController fullNameController = TextEditingController();
//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController phoneController = TextEditingController();
//   final TextEditingController genderController = TextEditingController();
//   final TextEditingController dobController = TextEditingController();
//   final TextEditingController countryController = TextEditingController();
//   final TextEditingController stateController = TextEditingController();
//   final TextEditingController cityController = TextEditingController();
//   final TextEditingController pincodeController = TextEditingController();

//   @override
//   void initState() {
//     super.initState();
//     context.read<UserProfileBloc>().add(UserProfileLoadEvent());
//   }

//   @override
//   void didChangeDependencies() {
//     super.didChangeDependencies();
//     context.read<UserProfileBloc>().add(UserProfileLoadEvent());
//   }

//   void _updateProfile(BuildContext context) {
//     if (formKey.currentState!.validate()) {
//       context.read<MyProfileBloc>().add(UpdateMyProfileEvent(
//             email: emailController.text,
//             fullName: fullNameController.text,
//             gender: genderController.text.toUpperCase().trim(),
//             dob: dobController.text,
//             mobileNo: phoneController.text,
//             mobileNoStdCode: "+91",
//             countryId: countryController.text,
//             stateId: stateController.text,
//             cityId: cityController.text,
//             pincode: pincodeController.text,
//           ));
//     }
//   }

//   void _populateUserData(UserProfileModel userProfile) {
//     fullNameController.text =
//         "${userProfile.getMe.firstName} ${userProfile.getMe.lastName}";
//     emailController.text = userProfile.getMe.email;
//     phoneController.text = userProfile.getMe.userProfile[0].mobileNo;
//     genderController.text = userProfile.getMe.userProfile[0].gender;
//     dobController.text = userProfile.getMe.userProfile[0].dob != null
//         ? DateFormat("dd-MM-yyyy").format(userProfile.getMe.userProfile[0].dob!)
//         : "";
//     countryController.text = userProfile.getMe.userAddress[0].country ?? "";
//     stateController.text = userProfile.getMe.userAddress[0].state ?? "";
//     cityController.text = userProfile.getMe.userAddress[0].city ?? "";
//     pincodeController.text = userProfile.getMe.userAddress[0].pincode ?? "";
//   }

//   @override
//   Widget build(BuildContext context) {
//     double height = getScreenHeight(context) / 7;
//     final theme = Theme.of(context);

//     return BlocConsumer<MyProfileBloc, MyProfileState>(
//       listener: (context, state) {
//         if (state is MyProfileLoadingState) {
//           CommonLoader.showLoader();
//         } else if (state is MyProfileErrorState) {
//           CommonLoader.dismissLoader();
//           toast(state.errorMessage);
//         } else if (state is MyProfileSuccessState) {
//           CommonLoader.dismissLoader();
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text("Profile updated successfully!")),
//           );

//           // Reload user profile data
//           context.read<UserProfileBloc>().add(UserProfileLoadEvent());

//           // Wait for data update, then return to previous screen
//           Future.delayed(const Duration(milliseconds: 300), () {
//             Navigator.pop(context); // Go back to MyProfileScreen
//           });
//         }
//       },
//       builder: (context, state) {
//         return BlocBuilder<UserProfileBloc, UserProfileState>(
//           builder: (context, userProfileState) {
//             if (userProfileState is UserProfileLoadedState) {
//               _populateUserData(userProfileState.userProfileModel);
//             }

//             return SafeArea(
//               child: Scaffold(
//                 backgroundColor: theme.canvasColor,
//                 body: Column(
//                   children: [
//                     CustomAppBar(showBack: true, title: "My Profile"),
//                     sizeH25(),
//                     Expanded(
//                       child: SingleChildScrollView(
//                         child: CP(
//                           h: 16,
//                           child: Column(
//                             children: [
//                               AccountImage(
//                                 height: height,
//                                 showEditIcon: true,
//                                 onTap: () {},
//                               ),
//                               Form(
//                                 key: formKey,
//                                 child: Column(
//                                   children: [
//                                     sizeH25(),
//                                     _textField(context, fullNameController,
//                                         "Full Name"),
//                                     sizeH25(),
//                                     _dropdownField(
//                                         context, genderController, "Gender",
//                                         items: ["MALE", "FEMALE", "OTHER"]),
//                                     sizeH25(),
//                                     _datePickerField(
//                                         context, dobController, "Birth Date"),
//                                     sizeH25(),
//                                     _textField(context, phoneController,
//                                         "Phone Number",
//                                         isVerified: true),
//                                     sizeH25(),
//                                     _textField(
//                                         context, emailController, "Email",
//                                         isVerified: true),
//                                     sizeH25(),
//                                     _dropdownField(
//                                         context, countryController, "Country",
//                                         items: ["USA", "India", "Canada"]),
//                                     sizeH25(),
//                                     _dropdownField(
//                                         context, stateController, "State",
//                                         items: [
//                                           "Gujarat",
//                                           "Maharashtra",
//                                           "Madhya Pradesh"
//                                         ]),
//                                     sizeH25(),
//                                     _dropdownField(
//                                         context, cityController, "City",
//                                         items: ["Surat", "Mumbai", "Indore"]),
//                                     sizeH25(),
//                                     _textField(
//                                         context, pincodeController, "Pincode",
//                                         isMandatory: false),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                     CP(
//                       v: 16,
//                       h: 16,
//                       child: ThemeButton(
//                         onTap: () => _updateProfile(context),
//                         label: "Save Changes",
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           },
//         );
//       },
//     );
//   }

//   Widget _textField(
//       BuildContext context, TextEditingController controller, String label,
//       {bool isVerified = false, bool isMandatory = true}) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         TextFieldTitle(
//             label: label, isVerified: isVerified, isMendatory: isMandatory),
//         textFormField(
//           controller: controller,
//           context: context,
//           hintText: label,
//           funValidate: isMandatory
//               ? (val) => Validator.fieldRequired(val)
//               : (val) => null,
//           isborder: false,
//           initialValue: '',
//         ),
//       ],
//     );
//   }
// }

// Widget _dropdownField(
//     BuildContext context, TextEditingController controller, String label,
//     {required List<String> items}) {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       TextFieldTitle(label: label),
//       DropdownButtonFormField<String>(
//         value: items.contains(controller.text) ? controller.text : null,
//         decoration: InputDecoration(
//           hintText: label,
//           border: InputBorder.none,
//         ),
//         validator: (val) => Validator.fieldRequired(val),
//         onChanged: (value) => controller.text = value!,
//         items: items
//             .map((item) =>
//                 DropdownMenuItem<String>(value: item, child: Text(item)))
//             .toList(),
//         icon: Icon(Icons.arrow_drop_down, color: Theme.of(context).hintColor),
//       ),
//     ],
//   );
// }

// Widget _datePickerField(
//     BuildContext context, TextEditingController controller, String label) {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       TextFieldTitle(label: label),
//       TextFormField(
//         controller: controller,
//         readOnly: true,
//         decoration: InputDecoration(
//           hintText: label,
//           suffixIcon: InkWell(
//             onTap: () async {
//               DateTime? pickedDate = await showDatePicker(
//                 context: context,
//                 initialDate: DateTime.now(),
//                 firstDate: DateTime(1900),
//                 lastDate: DateTime.now(),
//               );
//               if (pickedDate != null) {
//                 controller.text = DateFormat("dd/MM/yyyy").format(pickedDate);
//               }
//             },
//             child: Icon(Icons.date_range),
//           ),
//         ),
//       ),
//     ],
//   );
// }

// import 'dart:io';

// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:intl/intl.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/myprofile/my_profile.event.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/myprofile/my_profile_bloc.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/myprofile/my_profile_state.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/user_profile/user_profile_bloc.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/user_profile/user_profile_event.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/user_profile/user_profile_state.dart';
// import 'package:udemy_x_ho_growth/utilities/custom/common_loader.dart';
// import 'package:udemy_x_ho_growth/utilities/package_export.dart';

// class MyProfileScreen extends StatefulWidget {
//   const MyProfileScreen({super.key});

//   @override
//   _MyProfileScreenState createState() => _MyProfileScreenState();
// }

// class _MyProfileScreenState extends State<MyProfileScreen>
//     with text_with_button, utils, formField {
//   final formKey = GlobalKey<FormState>();
//   final TextEditingController fullNameController = TextEditingController();
//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController phoneController = TextEditingController();
//   final TextEditingController genderController = TextEditingController();
//   final TextEditingController dobController = TextEditingController();
//   final TextEditingController countryController = TextEditingController();
//   final TextEditingController stateController = TextEditingController();
//   final TextEditingController cityController = TextEditingController();
//   final TextEditingController pincodeController = TextEditingController();

//   @override
//   void initState() {
//     super.initState();
//     context.read<UserProfileBloc>().add(UserProfileLoadEvent());
//   }

//   @override
//   void didChangeDependencies() {
//     super.didChangeDependencies();
//     context.read<UserProfileBloc>().add(UserProfileLoadEvent());
//   }

//   File? _selectedImage; // Store selected image

//   Future<void> _pickImage() async {
//     final ImagePicker picker = ImagePicker();

//     showModalBottomSheet(
//       context: context,
//       builder: (context) {
//         return SafeArea(
//           child: Wrap(
//             children: [
//               ListTile(
//                 leading: Icon(Icons.camera_alt),
//                 title: Text('Take a Photo'),
//                 onTap: () async {
//                   Navigator.pop(context);
//                   final XFile? pickedFile =
//                       await picker.pickImage(source: ImageSource.camera);
//                   _setImage(pickedFile);
//                 },
//               ),
//               ListTile(
//                 leading: Icon(Icons.photo_library),
//                 title: Text('Choose from Gallery'),
//                 onTap: () async {
//                   Navigator.pop(context);
//                   final XFile? pickedFile =
//                       await picker.pickImage(source: ImageSource.gallery);
//                   _setImage(pickedFile);
//                 },
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   void _setImage(XFile? pickedFile) {
//     if (pickedFile != null) {
//       setState(() {
//         _selectedImage = File(pickedFile.path);
//       });
//     }
//   }

//   void _updateProfile(BuildContext context) {
//     if (formKey.currentState!.validate()) {
//       context.read<MyProfileBloc>().add(UpdateMyProfileEvent(
//             email: emailController.text,
//             fullName: fullNameController.text,
//             gender: genderController.text.toUpperCase().trim(),
//             dob: dobController.text,
//             mobileNo: phoneController.text,
//             mobileNoStdCode: "+91",
//             countryId: countryController.text,
//             stateId: stateController.text,
//             cityId: cityController.text,
//             pincode: pincodeController.text,
//             profileImage: _selectedImage, // Pass image file
//           ));
//     }
//   }

//   void _populateUserData(UserProfileModel userProfile) {
//     fullNameController.text =
//         "${userProfile.getMe.firstName} ${userProfile.getMe.lastName}";
//     emailController.text = userProfile.getMe.email;
//     phoneController.text = userProfile.getMe.userProfile[0].mobileNo;
//     genderController.text = userProfile.getMe.userProfile[0].gender;
//     dobController.text = userProfile.getMe.userProfile[0].dob != null
//         ? DateFormat("dd-MM-yyyy").format(userProfile.getMe.userProfile[0].dob!)
//         : "";
//     countryController.text = userProfile.getMe.userAddress[0].country ?? "";
//     stateController.text = userProfile.getMe.userAddress[0].state ?? "";
//     cityController.text = userProfile.getMe.userAddress[0].city ?? "";
//     pincodeController.text = userProfile.getMe.userAddress[0].pincode ?? "";
//   }

//   @override
//   Widget build(BuildContext context) {
//     double height = getScreenHeight(context) / 7;
//     final theme = Theme.of(context);

//     return BlocConsumer<MyProfileBloc, MyProfileState>(
//       listener: (context, state) {
//         if (state is MyProfileLoadingState) {
//           CommonLoader.showLoader();
//         } else if (state is MyProfileErrorState) {
//           CommonLoader.dismissLoader();
//           toast(state.errorMessage);
//         } else if (state is MyProfileSuccessState) {
//           CommonLoader.dismissLoader();
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text("Profile updated successfully!")),
//           );

//           // Reload user profile data
//           context.read<UserProfileBloc>().add(UserProfileLoadEvent());

//           // Wait for data update, then return to previous screen
//           Future.delayed(const Duration(milliseconds: 300), () {
//             Navigator.pop(context); // Go back to MyProfileScreen
//           });
//         }
//       },
//       builder: (context, state) {
//         return BlocBuilder<UserProfileBloc, UserProfileState>(
//           builder: (context, userProfileState) {
//             if (userProfileState is UserProfileLoadedState) {
//               _populateUserData(userProfileState.userProfileModel);
//             }

//             return SafeArea(
//               child: Scaffold(
//                 backgroundColor: theme.canvasColor,
//                 body: Column(
//                   children: [
//                     CustomAppBar(showBack: true, title: "My Profile"),
//                     sizeH25(),
//                     Expanded(
//                       child: SingleChildScrollView(
//                         child: CP(
//                           h: 16,
//                           child: Column(
//                             children: [
//                               AccountImage(
//                                 height: height,
//                                 showEditIcon: true,
//                                 imagePath: _selectedImage
//                                     ?.path, // Show selected image if available
//                                 onTap: _pickImage, // Open camera/gallery on tap
//                               ),
//                               Form(
//                                 key: formKey,
//                                 child: Column(
//                                   children: [
//                                     sizeH25(),
//                                     _textField(context, fullNameController,
//                                         "Full Name"),
//                                     sizeH25(),
//                                     _dropdownField(
//                                         context, genderController, "Gender",
//                                         items: ["MALE", "FEMALE", "OTHER"]),
//                                     sizeH25(),
//                                     _datePickerField(
//                                         context, dobController, "Birth Date"),
//                                     sizeH25(),
//                                     _textField(context, phoneController,
//                                         "Phone Number",
//                                         isVerified: true),
//                                     sizeH25(),
//                                     _textField(
//                                         context, emailController, "Email",
//                                         isVerified: true),
//                                     sizeH25(),
//                                     _dropdownField(
//                                         context, countryController, "Country",
//                                         items: ["USA", "India", "Canada"]),
//                                     sizeH25(),
//                                     _dropdownField(
//                                         context, stateController, "State",
//                                         items: [
//                                           "Gujarat",
//                                           "Maharashtra",
//                                           "Madhya Pradesh"
//                                         ]),
//                                     sizeH25(),
//                                     _dropdownField(
//                                         context, cityController, "City",
//                                         items: ["Surat", "Mumbai", "Indore"]),
//                                     sizeH25(),
//                                     _textField(
//                                         context, pincodeController, "Pincode",
//                                         isMandatory: false),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                     CP(
//                       v: 16,
//                       h: 16,
//                       child: ThemeButton(
//                         onTap: () => _updateProfile(context),
//                         label: "Save Changes",
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           },
//         );
//       },
//     );
//   }

//   Widget _textField(
//       BuildContext context, TextEditingController controller, String label,
//       {bool isVerified = false, bool isMandatory = true}) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         TextFieldTitle(
//             label: label, isVerified: isVerified, isMendatory: isMandatory),
//         textFormField(
//           controller: controller,
//           context: context,
//           hintText: label,
//           funValidate: isMandatory
//               ? (val) => Validator.fieldRequired(val)
//               : (val) => null,
//           isborder: false,
//           initialValue: '',
//         ),
//       ],
//     );
//   }
// }

// Widget _dropdownField(
//     BuildContext context, TextEditingController controller, String label,
//     {required List<String> items}) {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       TextFieldTitle(label: label),
//       DropdownButtonFormField<String>(
//         value: items.contains(controller.text) ? controller.text : null,
//         decoration: InputDecoration(
//           hintText: label,
//           border: InputBorder.none,
//         ),
//         validator: (val) => Validator.fieldRequired(val),
//         onChanged: (value) => controller.text = value!,
//         items: items
//             .map((item) =>
//                 DropdownMenuItem<String>(value: item, child: Text(item)))
//             .toList(),
//         icon: Icon(Icons.arrow_drop_down, color: Theme.of(context).hintColor),
//       ),
//     ],
//   );
// }

// Widget _datePickerField(
//     BuildContext context, TextEditingController controller, String label) {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       TextFieldTitle(label: label),
//       TextFormField(
//         controller: controller,
//         readOnly: true,
//         decoration: InputDecoration(
//           hintText: label,
//           suffixIcon: InkWell(
//             onTap: () async {
//               DateTime? pickedDate = await showDatePicker(
//                 context: context,
//                 initialDate: DateTime.now(),
//                 firstDate: DateTime(1900),
//                 lastDate: DateTime.now(),
//               );
//               if (pickedDate != null) {
//                 controller.text = DateFormat("dd/MM/yyyy").format(pickedDate);
//               }
//             },
//             child: Icon(Icons.date_range),
//           ),
//         ),
//       ),
//     ],
//   );
// }

//image code

// import 'dart:convert';
// import 'dart:io';

// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:intl/intl.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/my-profile-picture/my_profile_picture_bloc.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/my-profile-picture/my_profile_picture_event.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/my-profile-picture/my_profile_picture_state.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/myprofile/my_profile.event.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/myprofile/my_profile_bloc.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/user_profile/user_profile_bloc.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/user_profile/user_profile_event.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/user_profile/user_profile_state.dart';
// import 'package:udemy_x_ho_growth/models/user_profile_model.dart';
// import 'package:udemy_x_ho_growth/utilities/custom/common_loader.dart';
// import 'package:udemy_x_ho_growth/utilities/package_export.dart';

// class MyProfileScreen extends StatelessWidget {
//   MyProfileScreen({super.key});

//   final formKey = GlobalKey<FormState>();

//   final TextEditingController fullNameController = TextEditingController();
//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController phoneController = TextEditingController();
//   final TextEditingController genderController = TextEditingController();
//   final TextEditingController dobController = TextEditingController();
//   final TextEditingController countryController = TextEditingController();
//   final TextEditingController stateController = TextEditingController();
//   final TextEditingController cityController = TextEditingController();
//   final TextEditingController pincodeController = TextEditingController();

//   void _pickImage(BuildContext context) async {
//     final ImagePicker picker = ImagePicker();

//     final XFile? pickedFile = await showModalBottomSheet<XFile>(
//       context: context,
//       builder: (context) {
//         return Wrap(
//           children: [
//             ListTile(
//               leading: const Icon(Icons.camera),
//               title: const Text("Take Photo"),
//               onTap: () async {
//                 final XFile? cameraFile =
//                     await picker.pickImage(source: ImageSource.camera);
//                 Navigator.pop(context, cameraFile);
//               },
//             ),
//             ListTile(
//               leading: const Icon(Icons.image),
//               title: const Text("Choose from Gallery"),
//               onTap: () async {
//                 final XFile? galleryFile =
//                     await picker.pickImage(source: ImageSource.gallery);
//                 Navigator.pop(context, galleryFile);
//               },
//             ),
//           ],
//         );
//       },
//     );

//     if (pickedFile != null) {
//       File imageFile = File(pickedFile.path);

//       // convert image from to base64
//       String imageName = imageFile.path;
//       List<int> imageBytes = await imageFile.readAsBytes();
//       String base64String = base64Encode(imageBytes);

//       context.read<MyProfilePictureBloc>().add(
//             UpdateProfilePictureEvent(
//               Name: imageName,
//               Content:
//                   base64String, // Optional: Use base64 encoding if required
//             ),
//           );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (context) => UserProfileBloc()..add(UserProfileLoadEvent()),
//       child: BlocConsumer<UserProfileBloc, UserProfileState>(
//         listener: (context, state) {
//           if (state is UserProfileLoadedState) {
//             _populateProfileData(state.userProfileModel);
//           }
//         },
//         builder: (context, state) {
//           return WillPopScope(
//             onWillPop: () async {
//               // Reload data when navigating back to Profile Screen
//               context.read<UserProfileBloc>().add(UserProfileLoadEvent());
//               return true;
//             },
//             child: SafeArea(
//               child: Scaffold(
//                 backgroundColor: Theme.of(context).canvasColor,
//                 body: Column(
//                   children: [
//                     CustomAppBar(showBack: true, title: "My Profile"),
//                     sizeH25(),
//                     Expanded(
//                       child: SingleChildScrollView(
//                         child: CP(
//                           h: 16,
//                           child: Column(
//                             children: [
//                               BlocConsumer<MyProfilePictureBloc,
//                                   MyProfilePictureState>(
//                                 listener: (context, state) {
//                                   if (state is MyProfilePictureLoadingState) {
//                                     CommonLoader.showLoader();
//                                     printDebug(
//                                         ">>> UPDATING PROFILE PICTURE...");
//                                   } else if (state
//                                       is MyProfilePictureErrorState) {
//                                     CommonLoader.dismissLoader();
//                                     toast(state.errorMessage);
//                                   } else if (state
//                                       is MyProfilePictureSuccessState) {
//                                     CommonLoader.dismissLoader();
//                                     printDebug(
//                                         ">>> PROFILE PICTURE UPDATED SUCCESSFULLY");
//                                     Repository.updateData();
//                                   }
//                                 },
//                                 builder: (context, state) {
//                                   return const SizedBox.shrink();
//                                 },
//                               ),
//                               AccountImage(
//                                 height: getScreenHeight(context) / 7,
//                                 showEditIcon: true,
//                                 onTap: () => _pickImage(context),
//                               ),
//                               _buildProfileForm(context),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                     CP(
//                       v: 16,
//                       h: 16,
//                       child: ThemeButton(
//                         onTap: () {
//                           if (formKey.currentState!.validate()) {
//                             _updateProfile(context);
//                           }
//                         },
//                         label: "Save Changes",
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }

//   void _populateProfileData(UserProfileModel userProfileModel) {
//     fullNameController.text =
//         "${userProfileModel.getMe.firstName} ${userProfileModel.getMe.lastName}";
//     emailController.text = userProfileModel.getMe.email;
//     phoneController.text = userProfileModel.getMe.userProfile[0].mobileNo;
//     String gender = userProfileModel.getMe.userProfile[0].gender.trim();

//     if (gender.isNotEmpty) {
//       genderController.text = gender[0].toUpperCase() +
//           gender.substring(1).toLowerCase(); // Ensure proper casing
//     }
//     if (userProfileModel.getMe.userProfile[0].dob != null) {
//       dobController.text = DateFormat("dd-MM-yyyy")
//           .format(userProfileModel.getMe.userProfile[0].dob!);
//     }

//     if (userProfileModel.getMe.userAddress.isNotEmpty) {
//       countryController.text =
//           userProfileModel.getMe.userAddress[0].country ?? "";
//       stateController.text = userProfileModel.getMe.userAddress[0].state ?? "";
//       cityController.text = userProfileModel.getMe.userAddress[0].city ?? "";
//       pincodeController.text =
//           userProfileModel.getMe.userAddress[0].pincode ?? "";
//     }
//   }

//   void _updateProfile(BuildContext context) {
//     context.read<MyProfileBloc>().add(UpdateMyProfileEvent(
//           email: emailController.text,
//           fullName: fullNameController.text,
//           gender: genderController.text.toUpperCase().trim(),
//           dob: dobController.text,
//           mobileNo: phoneController.text,
//           mobileNoStdCode: "+91",
//           countryId: countryController.text,
//           stateId: stateController.text,
//           cityId: cityController.text,
//           pincode: pincodeController.text,
//           profileImage: null,
//         ));
//     Navigator.pushReplacement(
//       context,
//       MaterialPageRoute(builder: (context) => AccountScreen()),
//     );
//   }

//   Widget _buildProfileForm(BuildContext context) {
//     return Form(
//       key: formKey,
//       child: Column(
//         children: [
//           sizeH25(),
//           _textField(context, fullNameController, "Full Name"),
//           sizeH25(),
//           _dropdownField(context, genderController, "Gender",
//               items: ["Male", "Female", "Other"]),
//           sizeH25(),
//           _datePickerField(context, dobController, "Birth Date"),
//           sizeH25(),
//           _textField(context, phoneController, "Phone Number",
//               isVerified: true),
//           sizeH25(),
//           _textField(context, emailController, "Email", isVerified: true),
//           sizeH25(),
//           _dropdownField(context, countryController, "Country",
//               items: ["USA", "India", "Canada"]),
//           sizeH25(),
//           _dropdownField(context, stateController, "State",
//               items: ["Gujarat", "Maharashtra", "Madhya Pradesh"]),
//           sizeH25(),
//           _dropdownField(context, cityController, "City",
//               items: ["Surat", "Mumbai", "Indore"]),
//           sizeH25(),
//           _textField(context, pincodeController, "Pincode", isMandatory: false),
//         ],
//       ),
//     );
//   }

//   Widget sizeH25() {
//     return SizedBox(height: 25);
//   }

//   double getScreenHeight(BuildContext context) {
//     return MediaQuery.of(context).size.height;
//   }

//   Widget _textField(
//       BuildContext context, TextEditingController controller, String label,
//       {bool isVerified = false, bool isMandatory = true}) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         TextFieldTitle(
//             label: label, isVerified: isVerified, isMendatory: isMandatory),
//         TextFormField(
//           controller: controller,
//           decoration: InputDecoration(hintText: label),
//           validator:
//               isMandatory ? (val) => val!.isEmpty ? 'Required' : null : null,
//         ),
//       ],
//     );
//   }

//   Widget _dropdownField(
//       BuildContext context, TextEditingController controller, String label,
//       {required List<String> items}) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         TextFieldTitle(label: label),
//         DropdownButtonFormField<String>(
//           value: items.contains(controller.text) ? controller.text : null,
//           decoration: InputDecoration(hintText: label),
//           validator: (val) => val == null || val.isEmpty ? 'Required' : null,
//           onChanged: (value) {
//             if (value != null) {
//               controller.text = value;
//             }
//           },
//           items: items
//               .map((item) => DropdownMenuItem<String>(
//                     value: item,
//                     child: Text(item),
//                   ))
//               .toList(),
//         ),
//       ],
//     );
//   }

//   Widget _datePickerField(
//       BuildContext context, TextEditingController controller, String label) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         TextFieldTitle(label: label),
//         TextFormField(
//           controller: controller,
//           readOnly: true,
//           decoration: InputDecoration(
//             hintText: label,
//             suffixIcon: InkWell(
//               onTap: () async {
//                 DateTime? pickedDate = await showDatePicker(
//                   context: context,
//                   initialDate: DateTime.now(),
//                   firstDate: DateTime(1900),
//                   lastDate: DateTime.now(),
//                 );
//                 if (pickedDate != null) {
//                   controller.text = DateFormat("dd/MM/yyyy").format(pickedDate);
//                 }
//               },
//               child: Icon(Icons.date_range),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/my-profile-picture/my_profile_picture_bloc.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/my-profile-picture/my_profile_picture_event.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/my-profile-picture/my_profile_picture_state.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/myprofile/my_profile.event.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/myprofile/my_profile_bloc.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/user_profile/user_profile_bloc.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/user_profile/user_profile_event.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/user_profile/user_profile_state.dart';
import 'package:udemy_x_ho_growth/models/user_profile_model.dart';
import 'package:udemy_x_ho_growth/utilities/custom/common_loader.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class MyProfileScreen extends StatelessWidget {
  MyProfileScreen({super.key});

  final formKey = GlobalKey<FormState>();

  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController genderController = TextEditingController();
  final TextEditingController dobController = TextEditingController();
  final TextEditingController countryController = TextEditingController();
  final TextEditingController stateController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController pincodeController = TextEditingController();

  void _pickImage(BuildContext context) async {
    final ImagePicker picker = ImagePicker();

    final XFile? pickedFile = await showModalBottomSheet<XFile>(
      context: context,
      builder: (context) {
        return Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.camera),
              title: const Text("Take Photo"),
              onTap: () async {
                final XFile? cameraFile =
                    await picker.pickImage(source: ImageSource.camera);
                Navigator.pop(context, cameraFile);
              },
            ),
            ListTile(
              leading: const Icon(Icons.image),
              title: const Text("Choose from Gallery"),
              onTap: () async {
                final XFile? galleryFile =
                    await picker.pickImage(source: ImageSource.gallery);
                Navigator.pop(context, galleryFile);
              },
            ),
          ],
        );
      },
    );

    if (pickedFile != null) {
      File imageFile = File(pickedFile.path);

      // convert image from to base64
      String imageName = imageFile.path;
      List<int> imageBytes = await imageFile.readAsBytes();
      String base64String = base64Encode(imageBytes);

      context.read<MyProfilePictureBloc>().add(
            UpdateProfilePictureEvent(
              Name: imageName,
              Content:
                  base64String, // Optional: Use base64 encoding if required
            ),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => UserProfileBloc()..add(UserProfileLoadEvent()),
      child: BlocConsumer<UserProfileBloc, UserProfileState>(
        listener: (context, state) {
          if (state is UserProfileLoadedState) {
            _populateProfileData(state.userProfileModel);
          }
        },
        builder: (context, state) {
          return WillPopScope(
            onWillPop: () async {
              // Reload data when navigating back to Profile Screen
              context.read<UserProfileBloc>().add(UserProfileLoadEvent());
              return true;
            },
            child: SafeArea(
              child: Scaffold(
                backgroundColor: Theme.of(context).canvasColor,
                body: Column(
                  children: [
                    CustomAppBar(showBack: true, title: "My Profile"),
                    sizeH25(),
                    Expanded(
                      child: SingleChildScrollView(
                        child: CP(
                          h: 16,
                          child: Column(
                            children: [
                              BlocConsumer<MyProfilePictureBloc,
                                  MyProfilePictureState>(
                                listener: (context, state) {
                                  if (state is MyProfilePictureLoadingState) {
                                    CommonLoader.showLoader();
                                    printDebug(
                                        ">>> UPDATING PROFILE PICTURE...");
                                  } else if (state
                                      is MyProfilePictureErrorState) {
                                    CommonLoader.dismissLoader();
                                    toast(state.errorMessage);
                                  } else if (state
                                      is MyProfilePictureSuccessState) {
                                    CommonLoader.dismissLoader();
                                    printDebug(
                                        ">>> PROFILE PICTURE UPDATED SUCCESSFULLY");
                                    Repository.updateData();

                                    context
                                        .read<UserProfileBloc>()
                                        .add(UserProfileLoadEvent());
                                  }
                                },
                                builder: (context, state) {
                                  return const SizedBox.shrink();
                                },
                              ),
                              AccountImage(
                                height: getScreenHeight(context) / 7,
                                showEditIcon: true,
                                onTap: () => _pickImage(context),
                              ),
                              _buildProfileForm(context),
                            ],
                          ),
                        ),
                      ),
                    ),
                    CP(
                      v: 16,
                      h: 16,
                      child: ThemeButton(
                        onTap: () {
                          if (formKey.currentState!.validate()) {
                            _updateProfile(context);
                          }
                        },
                        label: "Save Changes",
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  void _populateProfileData(UserProfileModel userProfileModel) {
    fullNameController.text =
        "${userProfileModel.getMe.firstName} ${userProfileModel.getMe.lastName}";
    emailController.text = userProfileModel.getMe.email;
    phoneController.text = userProfileModel.getMe.userProfile[0].mobileNo;
    String gender = userProfileModel.getMe.userProfile[0].gender.trim();

    if (gender.isNotEmpty) {
      genderController.text = gender[0].toUpperCase() +
          gender.substring(1).toLowerCase(); // Ensure proper casing
    }
    if (userProfileModel.getMe.userProfile[0].dob != null) {
      dobController.text = DateFormat("dd-MM-yyyy")
          .format(userProfileModel.getMe.userProfile[0].dob!);
    }

    if (userProfileModel.getMe.userAddress.isNotEmpty) {
      countryController.text =
          userProfileModel.getMe.userAddress[0].country ?? "";
      stateController.text = userProfileModel.getMe.userAddress[0].state ?? "";
      cityController.text = userProfileModel.getMe.userAddress[0].city ?? "";
      pincodeController.text =
          userProfileModel.getMe.userAddress[0].pincode ?? "";
    }
  }

  void _updateProfile(BuildContext context) {
    context.read<MyProfileBloc>().add(UpdateMyProfileEvent(
          email: emailController.text,
          fullName: fullNameController.text,
          gender: genderController.text.toUpperCase().trim(),
          dob: dobController.text,
          mobileNo: phoneController.text,
          mobileNoStdCode: "+91",
          countryId: countryController.text,
          stateId: stateController.text,
          cityId: cityController.text,
          pincode: pincodeController.text,
          profileImage: null,
        ));
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => AccountScreen()),
    );
  }

  Widget _buildProfileForm(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        children: [
          sizeH25(),
          _textField(context, fullNameController, "Full Name"),
          sizeH25(),
          _dropdownField(context, genderController, "Gender",
              items: ["Male", "Female", "Other"]),
          sizeH25(),
          _datePickerField(context, dobController, "Birth Date"),
          sizeH25(),
          _textField(context, phoneController, "Phone Number",
              isVerified: true),
          sizeH25(),
          _textField(context, emailController, "Email", isVerified: true),
          sizeH25(),
          _dropdownField(context, countryController, "Country",
              items: ["USA", "India", "Canada"]),
          sizeH25(),
          _dropdownField(context, stateController, "State",
              items: ["Gujarat", "Maharashtra", "Madhya Pradesh"]),
          sizeH25(),
          _dropdownField(context, cityController, "City",
              items: ["Surat", "Mumbai", "Indore"]),
          sizeH25(),
          _textField(context, pincodeController, "Pincode", isMandatory: false),
        ],
      ),
    );
  }

  Widget sizeH25() {
    return SizedBox(height: 25);
  }

  double getScreenHeight(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }

  Widget _textField(
      BuildContext context, TextEditingController controller, String label,
      {bool isVerified = false, bool isMandatory = true}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFieldTitle(
            label: label, isVerified: isVerified, isMendatory: isMandatory),
        TextFormField(
          controller: controller,
          decoration: InputDecoration(hintText: label),
          validator:
              isMandatory ? (val) => val!.isEmpty ? 'Required' : null : null,
        ),
      ],
    );
  }

  Widget _dropdownField(
      BuildContext context, TextEditingController controller, String label,
      {required List<String> items}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFieldTitle(label: label),
        DropdownButtonFormField<String>(
          value: items.contains(controller.text) ? controller.text : null,
          decoration: InputDecoration(hintText: label),
          validator: (val) => val == null || val.isEmpty ? 'Required' : null,
          onChanged: (value) {
            if (value != null) {
              controller.text = value;
            }
          },
          items: items
              .map((item) => DropdownMenuItem<String>(
                    value: item,
                    child: Text(item),
                  ))
              .toList(),
        ),
      ],
    );
  }

  Widget _datePickerField(
      BuildContext context, TextEditingController controller, String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFieldTitle(label: label),
        TextFormField(
          controller: controller,
          readOnly: true,
          decoration: InputDecoration(
            hintText: label,
            suffixIcon: InkWell(
              onTap: () async {
                DateTime? pickedDate = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(1900),
                  lastDate: DateTime.now(),
                );
                if (pickedDate != null) {
                  controller.text = DateFormat("dd/MM/yyyy").format(pickedDate);
                }
              },
              child: Icon(Icons.date_range),
            ),
          ),
        ),
      ],
    );
  }
}
