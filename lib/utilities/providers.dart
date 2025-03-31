import 'package:udemy_x_ho_growth/controllers/bloc/my-profile-picture/my_profile_picture_bloc.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/myprofile/my_profile_bloc.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/send-Email-Otp/send_email_otp_bloc.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/social-Login/social_login_bloc.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/user-change-password/change_password_bloc.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/controllers/cubit/theme_cubit.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/my_course/my_course_bloc.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/user_sign_up/user_signup_bloc.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/user_profile/user_profile_bloc.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/course_detail/course_details_bloc.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/forgotpassword/forgot_password_bloc.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/verify%20password/verify_password_bloc.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/dashboard_courses/dashboard_course_bloc.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/otp_verification.dart/otp_verification_bloc.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/download_certificate/download_certificate_bloc.dart';

getProviders() {
  return [
    // * Manan
    BlocProvider(create: (_) => DotIndicatorCubit()),
    BlocProvider(create: (_) => SplashScreenCubit()),
    BlocProvider(create: (_) => DashboardCubit()),
    BlocProvider(create: (_) => ButtonTabCubit()),
    BlocProvider(create: (_) => TopBannerCubit()),
    BlocProvider(create: (_) => ScrollCubit()),
    BlocProvider(create: (_) => SliderCubit()),
    BlocProvider(create: (_) => ExpansionCubit()),
    BlocProvider(create: (_) => ThemeCubit()),
    BlocProvider(create: (_) => UserLoginBloc()),
    BlocProvider(create: (_) => UserProfileBloc()),
    BlocProvider(create: (_) => DashboardCourseBloc()),
    BlocProvider(create: (_) => CourseDetailsBloc()),
    BlocProvider(create: (_) => MyCourseBloc()),
    BlocProvider(create: (_) => DownloadCertificateBloc()),
    // * Harshila
    BlocProvider(create: (_) => UserSignupBloc()),
    BlocProvider(create: (_) => OtpVerificationBloc()),
    BlocProvider(create: (_) => OtpVerificationBloc()),
    BlocProvider(create: (_) => ForgetPasswordBloc()),
    BlocProvider(create: (_) => VerifyPasswordBloc()),
    BlocProvider(create: (_) => SocialLoginBloc()),
    BlocProvider(create: (_) => MyProfileBloc()),
    BlocProvider(create: (_) => MyProfilePictureBloc()),
    BlocProvider(create: (_) => SendEmailOtpBloc()),
    BlocProvider(create: (_) => ChangePasswordBloc()),
  ];
}
