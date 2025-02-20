import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class QuizQuestionsScreen extends StatefulWidget {
  const QuizQuestionsScreen({super.key});

  @override
  State<QuizQuestionsScreen> createState() => _QuizQuestionsScreenState();
}

class _QuizQuestionsScreenState extends State<QuizQuestionsScreen>
    with text_with_button, utils {
  int currentQuestionIndex = 0;
  List<Questions> questions = [
    Questions(
      question: "What is Flutter?",
      options: [
        "A programming language",
        "A UI toolkit for building natively compiled applications",
        "An IDE for mobile development",
        "A backend framework"
      ],
      answer: "A UI toolkit for building natively compiled applications",
      selected_answer: "",
    ),
    Questions(
      question: "Which of the following is used to manage state in Flutter?",
      options: [
        "StatefulWidget",
        "StatelessWidget",
        "InheritedWidget",
        "Provider"
      ],
      answer: "Provider",
      selected_answer: "",
    ),
    Questions(
      question: "What is the default layout widget in Flutter?",
      options: ["Container", "Column", "Row", "Scaffold"],
      answer: "Scaffold",
      selected_answer: "",
    ),
    Questions(
      question: "Which programming language is used to build Flutter apps?",
      options: ["Dart", "Java", "Kotlin", "JavaScript"],
      answer: "Dart",
      selected_answer: "",
    ),
    Questions(
      question: "What does the 'hot reload' feature in Flutter do?",
      options: [
        "Reloads the app from the beginning",
        "Instantly updates the app with code changes without losing state",
        "Restarts the device",
        "Updates the Flutter framework"
      ],
      answer:
          "Instantly updates the app with code changes without losing state",
      selected_answer: "",
    ),
  ];

  Timer? _timer;
  int _start = 60;

  @override
  void initState() {
    timer();
    super.initState();
  }

  @override
  void dispose() {
    cancelTimer();
    super.dispose();
  }

  void cancelTimer() {
    printD(">>> Cancel Timer called");
    _timer!.cancel();
  }

  String formatTime(int totalSeconds) {
    int minutes = totalSeconds ~/ 60;
    int seconds = totalSeconds % 60;

    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  timer() {
    const oneSec = Duration(seconds: 1);
    _timer = Timer.periodic(
      oneSec,
      (Timer timer) {
        if (_start == 0) {
          onSubmit();
          setState(() {
            timer.cancel();
          });
        } else {
          setState(() {
            _start--;
          });
        }
      },
    );
  }

  bool isAnswerSelected = false;
  @override
  Widget build(BuildContext context) {
    Questions currentQuestion = questions[currentQuestionIndex];
    isAnswerSelected = currentQuestion.selected_answer == "";

    final theme = Theme.of(context);
    return PopScope(
      canPop: false,
      child: SafeArea(
          child: Scaffold(
        backgroundColor: theme.canvasColor,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CP(
              h: 16,
              child: CustomAppBar(
                title: "Flutter Quiz 1",
                fontWeight: 4,
              ),
            ),
            Expanded(
                child: CP(
              h: 16,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  sizeH25(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(
                            CupertinoIcons.clock,
                            size: 28,
                          ),
                          sizeW10(),
                          text(
                            text: formatTime(_start),
                            fontSize: 22,
                            textColor: theme.cardColor,
                            fontWeight: 7,
                          )
                        ],
                      ),
                      text(
                        text:
                            "${CustomStrings.que} : ${currentQuestionIndex + 1} ${CustomStrings.of} ${questions.length}",
                        fontSize: 14,
                        textColor: theme.cardColor,
                      )
                    ],
                  ),
                  sizeH25(),
                  text(
                    text:
                        "${CustomStrings.questions} : ${currentQuestionIndex + 1}",
                    fontSize: 18,
                    textColor: theme.cardColor,
                    fontWeight: 5,
                  ),
                  sizeH10(),
                  text(
                    text: currentQuestion.question,
                    fontSize: 20,
                    textColor: theme.cardColor,
                    fontWeight: 7,
                  ),
                  sizeH25(),
                  ...currentQuestion.options.map((option) {
                    return QuizOptions(
                      question: currentQuestion,
                      optionLabel: option,
                      onSelect: () {
                        setState(() {
                          questions[currentQuestionIndex] =
                              currentQuestion.copywith(selected_answer: option);
                          isAnswerSelected = true;
                        });
                      },
                    );
                  })
                ],
              ),
            )),
            Divider(
              color: theme.cardColor,
            ),
            CP(
              v: 10,
              h: 16,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  currentQuestionIndex == 0
                      ? Container()
                      : Expanded(
                          child: AddToCart(
                            onTap: previousQuizQuestion,
                            label: CustomStrings.previous_question,
                            borderRadius: 5,
                          ),
                        ),
                  sizeW10(),
                  currentQuestionIndex == questions.length - 1
                      ? Expanded(
                          child: ThemeButton(
                            disableColor: isAnswerSelected
                                ? CustomColors.buttonDisable
                                : null,
                            onDisable: onDisable,
                            onTap: onSubmit,
                            label: CustomStrings.submit,
                            fontSize: 16,
                            borderRadius: 5,
                          ),
                        )
                      : Expanded(
                          child: ThemeButton(
                            disableColor: isAnswerSelected
                                ? CustomColors.buttonDisable
                                : null,
                            onDisable: onDisable,
                            onTap: nextQuizQuestion,
                            label: CustomStrings.next_question,
                            fontSize: 16,
                            borderRadius: 5,
                          ),
                        ),
                ],
              ),
            ),
            sizeH(5),
          ],
        ),
      )),
    );
  }

  void onDisable() {
    toast(CustomStrings.please_select_answer);
  }

  void nextQuizQuestion() {
    if (currentQuestionIndex < questions.length - 1) {
      setState(() {
        currentQuestionIndex++;
      });
    }
  }

  void previousQuizQuestion() {
    if (currentQuestionIndex > 0) {
      setState(() {
        currentQuestionIndex--;
      });
    }
  }

  void onSubmit() {
    cancelTimer();
    Navigation.pushNamedArgs(quizResultScreen, {
      CustomStrings.questions.toLowerCase(): questions,
    });
  }
}
