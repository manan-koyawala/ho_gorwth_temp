// import 'package:flutter/material.dart';

// class AboutCourseScreen extends StatefulWidget {
//   const AboutCourseScreen({super.key, required this.courseData});

//   final Map<String, String> courseData;

//   @override
//   _AboutCourseScreenState createState() => _AboutCourseScreenState();
// }

// class _AboutCourseScreenState extends State<AboutCourseScreen> {
//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return Scaffold(
//       backgroundColor: theme.canvasColor, // Set background color from theme
//       appBar: AppBar(
//         backgroundColor: Colors.black, // Set AppBar color to black
//         elevation: 0, // Remove AppBar shadow
//         title: Text(
//           "About This Course",
//           style: theme.textTheme.titleLarge?.copyWith(
//               color: Colors.white), // Set title color to white for contrast
//         ),
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               "Master Python Programming in Just a Few Hours! Learn how to optimize your webpage for different screen sizes and platforms.",
//               style: theme.textTheme.bodyLarge
//                   ?.copyWith(fontSize: 22), // Increased font size
//             ),
//             const SizedBox(height: 12),
//             _buildFullText(context),
//           ],
//         ),
//       ),
//     );
//   }
// }

// Widget _buildFullText(BuildContext context) {
//   String fullText = '''
// IMPORTANT NOTE: The material of this course is also covered in my other course about Python programming and development. Scroll to the bottom of this page to check out that course, too! If you're already taking my other course, you already have all it takes to start mastering Python today!

// "Best Python course on Udemy: If you're interested in Python, but want more than just a "how to use Python" course, I highly recommend this one." — Florian Giusti

// "Very helpful to us left-brained people: I am familiar with Python basics, but I needed instruction in real-world Python applications. This course gave me practical, impactful techniques for making Python scripts more efficient and engaging." — Susan Darlene Cain

// "The most educational instructor ever!: Everything is good about this course, you learn a lot, the instructor is excellent and the production is flawless. Love this course!

// "The most educational instructor ever!: Everything is good about this course, you learn a lot, the instructor is excellent and the production is flawless. Love this course!

// "The most educational instructor ever!: Everything is good about this course, you learn a lot, the instructor is excellent and the production is flawless. Love this course!

// "The most educational instructor ever!: Everything is good about this course, you learn a lot, the instructor is excellent and the production is flawless. Love this course!

// "The most educational instructor ever!: Everything is good about this course, you learn a lot, the instructor is excellent and the production is flawless. Love this course!
// ''';

//   return Text(
//     fullText,
//     style: const TextStyle(fontSize: 16),
//   );
// }

import 'package:flutter/material.dart';
import 'package:udemy_x_ho_growth/utilities/custom/custom_strings.dart';
import 'package:udemy_x_ho_growth/widgets/custom_app_bar.dart';

class AboutCourseScreen extends StatefulWidget {
  const AboutCourseScreen({super.key, required this.courseData});

  final Map<String, String> courseData;

  @override
  _AboutCourseScreenState createState() => _AboutCourseScreenState();
}

class _AboutCourseScreenState extends State<AboutCourseScreen> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Explicitly set AppBar color to white in light theme, black in dark theme
    final appBarColor =
        theme.brightness == Brightness.dark ? Colors.black : Colors.white;
    final titleColor =
        theme.brightness == Brightness.dark ? Colors.white : Colors.black;

    return SafeArea(
      child: Scaffold(
        backgroundColor: theme.canvasColor,
        body: SingleChildScrollView(
          // Enable vertical scrolling
          padding: const EdgeInsets.symmetric(
              horizontal: 16.0, vertical: 8.0), // Add padding to the body
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start, // Align content to the start
            children: [
              CustomAppBar(
                showBack: true,
                title: CustomStrings.about_this_course,
              ),
              const SizedBox(height: 16), // Add margin between components
              Text(
                "Master Python Programming in Just a Few Hours! Learn how to optimize your webpage for different screen sizes and platforms.",
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontSize: 22, // Increased font size
                  color: titleColor, // Set title color based on theme
                ),
              ),
              const SizedBox(height: 12),
              _buildFullText(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFullText(BuildContext context) {
    String fullText = '''
IMPORTANT NOTE: The material of this course is also covered in my other course about Python programming and development. Scroll to the bottom of this page to check out that course, too! If you're already taking my other course, you already have all it takes to start mastering Python today!

"Best Python course on Udemy: If you're interested in Python, but want more than just a "how to use Python" course, I highly recommend this one." — Florian Giusti

"Very helpful to us left-brained people: I am familiar with Python basics, but I needed instruction in real-world Python applications. This course gave me practical, impactful techniques for making Python scripts more efficient and engaging." — Susan Darlene Cain

"The most educational instructor ever!: Everything is good about this course, you learn a lot, the instructor is excellent and the production is flawless. Love this course!"

"The most educational instructor ever!: Everything is good about this course, you learn a lot, the instructor is excellent and the production is flawless. Love this course!"

"The most educational instructor ever!: Everything is good about this course, you learn a lot, the instructor is excellent and the production is flawless. Love this course!"

"The most educational instructor ever!: Everything is good about this course, you learn a lot, the instructor is excellent and the production is flawless. Love this course!"
''';

    return Text(
      fullText,
      style: const TextStyle(fontSize: 16),
    );
  }
}
