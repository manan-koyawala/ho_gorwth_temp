import 'package:udemy_x_ho_growth/screens/test.dart';
import 'package:udemy_x_ho_growth/screens/webview.dart';
import 'package:udemy_x_ho_growth/screens/quiz/quiz_rules.dart';
import 'package:udemy_x_ho_growth/screens/about_ho_growth.dart';
import 'package:udemy_x_ho_growth/screens/quiz/quiz_result.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/screens/my_profile_screen.dart';
import 'package:udemy_x_ho_growth/screens/quiz/quiz_questions.dart';
import 'package:udemy_x_ho_growth/screens/quiz/quiz_rules_temp.dart';
import 'package:udemy_x_ho_growth/screens/read_document_screen.dart';
import 'package:udemy_x_ho_growth/screens/quiz/quiz_result_temp.dart';
import 'package:udemy_x_ho_growth/screens/payment_history_screen.dart';
import 'package:udemy_x_ho_growth/screens/change_password_screen.dart';
import 'package:udemy_x_ho_growth/screens/quiz/quiz_questions_temp.dart';
import 'package:udemy_x_ho_growth/screens/course_enroll_success_screen.dart';
import 'package:udemy_x_ho_growth/screens/my_learnings/my_learning_detailed_screen_temp.dart';

// * Route names
const String splashScreen = "splash_screen";
const String onboardingScreen = "on_boarding_screen";
const String signInScreen = "sign_in_screen";
const String signUpScreen = "sign_up_screen";
const String dashboardScreen = "dashboard_screen";
const String featuredScreen = "featured_screen";
const String searchScreen = "search_screen";
const String myLearningScreen = "my_learning_screen";
const String wishlistScreen = "mylist_screen";
const String accountScreen = "account_screen";
const String detailedScreen = "detailed_screen";

const String curriculumScreen = "curriculum_screen";
const String seeAllCoursesScreen = "see_all_courses_screen";
const String myLearningDetailedScreen = "my_learning_detailed_screen";
const String myLearningDetailedScreenTemp = "my_learning_detailed_screen_temp";
const String notificationScreen = "notification_screen";
const String myProfileScreen = "my_profile_screen";
const String changePasswordScreen = "change_password_screen";
const String paymentHistoryScreen = "payment_history_screen";
const String aboutHoGrowthScreen = "about_hogrowth_screen";
const String webView = "web_view";
const String quizRulesScreen = "quiz_rules_screen";
const String quizRulesScreenTemp = "quiz_rules_screen_temp";
const String quizQuestionScreen = "quiz_questions_screen";
const String quizQuestionScreenTemp = "quiz_questions_screen_temp";
const String quizResultScreen = "quiz_result_screen";
const String quizResultScreenTemp = "quiz_result_screen_temp";
const String courseEnrollSuccessScreen = "course_enroll_success_screen";
const String readDocumentScreen = "read_document_screen";
const String test = "test";

// * Contoller
MaterialPageRoute<dynamic> contoller(RouteSettings routes) {
  switch (routes.name) {
    case splashScreen:
      return Navigation.route(SplashScreen());
    case onboardingScreen:
      return Navigation.route(OnBoardingScreen());
    case signInScreen:
      return Navigation.route(SignInScreen());
    case signUpScreen:
      return Navigation.route(SignUpScreen());
    case dashboardScreen:
      return Navigation.route(DashboardScreen());
    case featuredScreen:
      return Navigation.route(FeaturedScreen());
    case searchScreen:
      return Navigation.route(SearchScreen());
    case myLearningScreen:
      return Navigation.route(MyLearningsScreen());
    case wishlistScreen:
      return Navigation.route(WishListScreen());
    case accountScreen:
      return Navigation.route(AccountScreen());
    case detailedScreen:
      final args = routes.arguments as Map?;
      return Navigation.route(DetailedProductScreen(
        heroTag: args!["heroTag"],
        courseId: args["courseId"],
      ));

    case curriculumScreen:
      final args = routes.arguments as Map?;
      return Navigation.route(CurriculumScreen(
        section: args!["sections"],
        length: args["length"],
      ));
    case seeAllCoursesScreen:
      final args = routes.arguments as Map?;
      return Navigation.route(SeeAllCoursesScreen(
        courseList: args![CustomStrings.course_list],
        top_label: args[CustomStrings.course_label],
      ));

    case myLearningDetailedScreenTemp:
      final args = routes.arguments as Map?;
      return Navigation.route(MyLearningDetailedScreenTemp(
        course_id: args!["courseId"],
        courseName: args["courseName"],
        courseAuthor: args["courseAuthor"],
        imageUrl: args["imageUrl"],
        buildContext: args["buildContext"],
      ));
    case notificationScreen:
      return Navigation.route(NotificationScreen());
    case myProfileScreen:
      return Navigation.route(MyProfileScreen());
    case changePasswordScreen:
      return Navigation.route(ChangePasswordScreen());
    case paymentHistoryScreen:
      return Navigation.route(PaymentHistoryScreen());
    case aboutHoGrowthScreen:
      return Navigation.route(AboutHoGrowthScreen());
    case webView:
      final args = routes.arguments as Map?;

      return Navigation.route(WebView(
        url: args!["url"],
        title: args["title"],
      ));
    case quizRulesScreen:
      return Navigation.route(QuizRulesScreen());
    case quizRulesScreenTemp:
      final args = routes.arguments as Map?;
      return Navigation.route(
        QuizRulesScreenTemp(
            quizDetails: args!["quiz"],
            courseId: args["courseId"],
            sectionId: args["sectionId"],
            lessonId: args["lessonId"],
            buildContext: args["buildContext"],
            eligiblePercentageForCertificate:
                args["eligiblePercentageForCertificate"]),
      );

    case quizQuestionScreen:
      return Navigation.route(QuizQuestionsScreen());
    case quizQuestionScreenTemp:
      final args = routes.arguments as Map?;

      return Navigation.route(QuizQuestionsScreenTemp(
        quizDetails: args!["quizDetails"],
        courseId: args["courseId"],
        sectionId: args["sectionId"],
        lessonId: args["lessonId"],
        buildContext: args["buildContext"],
        eligiblePercentageForCertificate:
            args["eligiblePercentageForCertificate"],
      ));
    case quizResultScreen:
      final args = routes.arguments as Map?;
      return Navigation.route(QuizResultScreen(
        questions: args![CustomStrings.questions.toLowerCase()],
      ));
    case quizResultScreenTemp:
      final args = routes.arguments as Map?;
      return Navigation.route(QuizResultScreenTemp(
        questions: args![CustomStrings.questions.toLowerCase()],
        quizDetails: args["quizDetails"],
        courseId: args["courseId"],
        sectionId: args["sectionId"],
        lessonId: args["lessonId"],
        quizId: args["quizId"],
        isTimeUp: args["isTimeUp"],
        buildContext: args["buildContext"],
        eligiblePercentageForCertificate:
            args["eligiblePercentageForCertificate"],
      ));
    case courseEnrollSuccessScreen:
      final args = routes.arguments as Map?;
      return Navigation.route(CourseEnrollSuccessScreen(
        courseName: args!["courseName"],
      ));
    case readDocumentScreen:
      final args = routes.arguments as Map?;
      return Navigation.route(ReadDocumentScreen(
        courseName: args!["courseName"],
        contentUrl: args["contentUrl"],
        lessonName: args["lessonName"],
      ));
    case test:
      final args = routes.arguments as Map?;

      return Navigation.route(Test(
        courseName: args!["courseName"],
        contentUrl: args["courseUrl"],
        lessonName: args["lessonName"],
      ));
    default:
      throw ("${routes.name} route doesn't exist");
  }
}
