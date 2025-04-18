import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:udemy_x_ho_growth/models/submit_quiz_model.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/models/my_course_details_model.dart';
import 'package:udemy_x_ho_growth/widgets/quiz/quiz_options_temp.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/submit_quiz/submit_quiz_bloc.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/submit_quiz/submit_quiz_event.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/submit_quiz/submit_quiz_state.dart';

class QuizQuestionsScreenTemp extends StatefulWidget {
  const QuizQuestionsScreenTemp(
      {super.key,
      required this.quizDetails,
      required this.courseId,
      required this.sectionId,
      required this.lessonId});

  final MyCourseDetailsQuiz quizDetails;
  final String courseId;
  final String sectionId;
  final String lessonId;

  @override
  State<QuizQuestionsScreenTemp> createState() => _QuizQuestionsScreenState();
}

class _QuizQuestionsScreenState extends State<QuizQuestionsScreenTemp>
    with text_with_button, utils {
  int currentQuestionIndex = 0;
  Timer? _timer;
  int _start = 0;
  late MyCourseDetailsQuiz quizDetails;
  late SubmitQuizModel submitQuiz; // all detials requied for submit quiz

  List<SubmitQuizQuestionAnswer> questionAnswer = [];
  List<SubmitQuizAnswersList> answers = [];

  bool isStart = true;

  @override
  void initState() {
    quizDetails = widget.quizDetails;
    quizDetails = MyCourseDetailsQuiz(
      eligibleMarksForCertificate: quizDetails.eligibleMarksForCertificate,
      id: quizDetails.id,
      reattemptLimit: quizDetails.reattemptLimit,
      status: quizDetails.status,
      totalMarks: quizDetails.totalMarks,
      type: quizDetails.type,
      title: quizDetails.title,
      hasTimeLimit: quizDetails.hasTimeLimit,
      duration: quizDetails.duration,
      questions: quizDetails.questions
          .map((question) => question.copyWith(selectedAnswer: ""))
          .toList(),
    );

    submitQuiz = SubmitQuizModel(
      courseId: widget.courseId,
      sectionId: widget.sectionId,
      lessonId: widget.lessonId,
      quizId: quizDetails.id,
      questionAnswer: questionAnswer,
    );

    context.read<SubmitQuizBloc>().add(SubmitQuizLoadEvent(
        submitQuizModel: submitQuiz,
        questionAnswers: questionAnswer,
        isStart: isStart,
        isQuizSubmit:
            currentQuestionIndex == quizDetails.questions.length - 1));

    if (quizDetails.hasTimeLimit) {
      timer();
    }
    _start = quizDetails.duration.toInt();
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

  // void submitQuizDetails() {
  //   var submitQuestion = quizDetails.questions[currentQuestionIndex];

  //   printDebug(">>>current Index $currentQuestionIndex");
  //   var selectedAnswerEntry = answers.firstWhere(
  //     (ans) => ans.index == currentQuestionIndex,
  //     orElse: () =>
  //         SubmitQuizAnswersList(index: currentQuestionIndex, answers: []),
  //   );

  //   if (selectedAnswerEntry.answers.isNotEmpty) {
  //     int existingIndex = questionAnswer
  //         .indexWhere((q) => q.questionId == '"${submitQuestion.id}"');

  //     final multipleAnswers =
  //         submitQuestion.answers.map((e) => '"$e"').toList();
  //     final correctMultiple = '[${multipleAnswers.join(', ')}]';

  //     if (existingIndex != -1) {
  //       questionAnswer[existingIndex] = SubmitQuizQuestionAnswer(
  //         hasMultipleAnswers:
  //             quizDetails.questions[currentQuestionIndex].hasMultipleAnswers,
  //         questionId: '"${submitQuestion.id}"',
  //         answers: selectedAnswerEntry.answers,
  //         correctAnswer: '"${submitQuestion.answers.first}"',
  //         mark: '"${submitQuestion.mark.toString()}"',
  //         correctMultipleAnswer: correctMultiple,
  //       );
  //     } else {
  //       questionAnswer.add(
  //         SubmitQuizQuestionAnswer(
  //           hasMultipleAnswers:
  //               quizDetails.questions[currentQuestionIndex].hasMultipleAnswers,
  //           questionId: '"${submitQuestion.id}"',
  //           answers: selectedAnswerEntry.answers,
  //           correctAnswer: '"${submitQuestion.answers.first}"',
  //           mark: '"${submitQuestion.mark.toString()}"',
  //           correctMultipleAnswer: correctMultiple,
  //         ),
  //       );
  //     }

  //     // Todo : call submit quiz api
  //     context.read<SubmitQuizBloc>().add(SubmitQuizLoadEvent(
  //         submitQuizModel: submitQuiz,
  //         questionAnswers: questionAnswer,
  //         isStart: isStart,
  //         isQuizSubmit:
  //             currentQuestionIndex == quizDetails.questions.length - 1));
  //     setState(() {
  //       isStart = false;
  //     });
  //   }
  // }

  void submitQuizDetails() {
    var submitQuestion = quizDetails.questions[currentQuestionIndex];

    printDebug(">>>current Index $currentQuestionIndex");
    var selectedAnswerEntry = answers.firstWhere(
      (ans) => ans.index == currentQuestionIndex,
      orElse: () =>
          SubmitQuizAnswersList(index: currentQuestionIndex, answers: []),
    );

    // Ensure answers are not empty
    if (selectedAnswerEntry.answers.isNotEmpty) {
      int existingIndex = questionAnswer
          .indexWhere((q) => q.questionId == '"${submitQuestion.id}"');

      final multipleAnswers =
          submitQuestion.answers.map((e) => '"$e"').toList();
      final correctMultiple = '[${multipleAnswers.join(', ')}]';

      // Check if answers are correctly formatted and correctAnswer isn't empty
      if (submitQuestion.hasMultipleAnswers) {
        final correctAnswerList =
            submitQuestion.selectedMultipleAnswers as List<String>;

        // Make sure correctAnswerList is not empty
        if (correctAnswerList.isNotEmpty) {
          if (existingIndex != -1) {
            questionAnswer[existingIndex] = SubmitQuizQuestionAnswer(
              hasMultipleAnswers: true,
              questionId: '"${submitQuestion.id}"',
              answers: selectedAnswerEntry.answers,
              correctAnswer: correctAnswerList
                  .join(', '), // Correct answer as comma-separated string
              mark: '"${submitQuestion.mark.toString()}"',
              correctMultipleAnswer: correctMultiple,
            );
          } else {
            questionAnswer.add(SubmitQuizQuestionAnswer(
              hasMultipleAnswers: true,
              questionId: '"${submitQuestion.id}"',
              answers: selectedAnswerEntry.answers,
              correctAnswer: correctAnswerList
                  .join(', '), // Correct answer as comma-separated string
              mark: '"${submitQuestion.mark.toString()}"',
              correctMultipleAnswer: correctMultiple,
            ));
          }
        } else {
          printDebug(">>> correctAnswer is empty, check the quiz setup");
        }
      } else {
        // Single answer logic (for non-multiple-choice questions)
        if (existingIndex != -1) {
          questionAnswer[existingIndex] = SubmitQuizQuestionAnswer(
            hasMultipleAnswers: false,
            questionId: '"${submitQuestion.id}"',
            answers: selectedAnswerEntry.answers,
            correctAnswer: '"${submitQuestion.selectedAnswer}"',
            mark: '"${submitQuestion.mark.toString()}"',
            correctMultipleAnswer: correctMultiple, // Single correct answer
          );
        } else {
          questionAnswer.add(SubmitQuizQuestionAnswer(
            hasMultipleAnswers: false,
            questionId: '"${submitQuestion.id}"',
            answers: selectedAnswerEntry.answers,
            correctAnswer: '"${submitQuestion.selectedAnswer}"',
            mark: '"${submitQuestion.mark.toString()}"',
            correctMultipleAnswer: correctMultiple, // Single correct answer
          ));
        }
      }

      // Todo: call submit quiz api
      context.read<SubmitQuizBloc>().add(SubmitQuizLoadEvent(
            submitQuizModel: submitQuiz,
            questionAnswers: questionAnswer,
            isStart: isStart,
            isQuizSubmit:
                currentQuestionIndex == quizDetails.questions.length - 1,
          ));

      setState(() {
        isStart = false;
      });
    } else {
      printDebug(">>> No answers selected for question ${submitQuestion.id}");
    }
  }

  timer() {
    const oneSec = Duration(seconds: 1);
    _timer = Timer.periodic(
      oneSec,
      (Timer timer) {
        if (_start == 0) {
          submitQuizDetails();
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
    MyCourseDetailsQuestions currentQuestion =
        quizDetails.questions[currentQuestionIndex];
    isAnswerSelected = currentQuestion.hasMultipleAnswers
        ? (currentQuestion.selectedMultipleAnswers == null ||
            currentQuestion.selectedMultipleAnswers!.isEmpty)
        : currentQuestion.selectedAnswer.isEmpty;

    final theme = Theme.of(context);
    return BlocListener<SubmitQuizBloc, SubmitQuizState>(
      listener: (context, state) {
        if (state is SubmitQuizLoadedState) {
          printDebug(">>> PROGRESS UPDATED");
        } else if (state is SubmitQuizErrorState) {
          printDebug(">>> PROGRESS UPDATE FAILED");
        }
      },
      child: PopScope(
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
                  title: quizDetails.title,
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
                      mainAxisAlignment: quizDetails.hasTimeLimit
                          ? MainAxisAlignment.spaceBetween
                          : MainAxisAlignment.end,
                      children: [
                        quizDetails.hasTimeLimit
                            ? Row(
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
                              )
                            : Container(),
                        text(
                          text:
                              "${CustomStrings.que} : ${currentQuestionIndex + 1} ${CustomStrings.of} ${quizDetails.questions.length}",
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
                    Expanded(
                      child: ListView(
                        shrinkWrap: true,
                        children: [
                          sizeH10(),
                          text(
                            text: currentQuestion.question,
                            fontSize: 20,
                            maxLines: 5,
                            textColor: theme.cardColor,
                            fontWeight: 7,
                          ),
                          sizeH25(),
                          ...currentQuestion.options.map((option) {
                            return QuizOptionsTemp(
                              question: currentQuestion,
                              optionLabel: option.optionText,
                              onSelect: () {
                                onOptionClick(currentQuestion, option);
                              },
                            );
                          })
                        ],
                      ),
                    )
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
                    currentQuestionIndex == quizDetails.questions.length - 1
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
      ),
    );
  }

  onOptionClick(
      MyCourseDetailsQuestions currentQuestion, MyCourseDetailsOptions option) {
    if (currentQuestion.hasMultipleAnswers) {
      setState(() {
        final question = quizDetails.questions[currentQuestionIndex];

        // Get current selected multiple answers or initialize empty list
        final currentAnswers = question.selectedMultipleAnswers ?? [];

        // Create a mutable copy
        List<String> updatedAnswers = List.from(currentAnswers);

        if (updatedAnswers.contains(option.optionText)) {
          // If already selected, remove it (toggle off)
          updatedAnswers.remove(option.optionText);
        } else {
          // Otherwise, add it (only once)
          updatedAnswers.add(option.optionText);
        }

        // Update question with new selectedMultipleAnswer list
        quizDetails.questions[currentQuestionIndex] =
            question.copyWith(selectedMultipleAnswers: updatedAnswers);

        // Update isAnswerSelected state
        printDebug(">>> update answers ${updatedAnswers.isNotEmpty}");
        isAnswerSelected = updatedAnswers.isEmpty;
        printDebug(">>> isAnswerSelected ${updatedAnswers.isNotEmpty}");
      });

      // Sync the answers list
      int existingIndex =
          answers.indexWhere((ans) => ans.index == currentQuestionIndex);

      final selectedAnswers =
          quizDetails.questions[currentQuestionIndex].selectedMultipleAnswers ??
              [];

      final formattedAnswers = selectedAnswers.map((a) => '"$a"').toList();

      if (existingIndex != -1) {
        // Update existing
        answers[existingIndex] = SubmitQuizAnswersList(
          index: currentQuestionIndex,
          answers: formattedAnswers,
        );
      } else {
        // Add new
        answers.add(SubmitQuizAnswersList(
          index: currentQuestionIndex,
          answers: formattedAnswers,
        ));
      }
    } else {
      setState(() {
        quizDetails.questions[currentQuestionIndex] =
            currentQuestion.copyWith(selectedAnswer: option.optionText);
        isAnswerSelected = true;
      });
      int existingIndex =
          answers.indexWhere((ans) => ans.index == currentQuestionIndex);

      if (existingIndex != -1) {
        // Update existing answer
        answers[existingIndex] = SubmitQuizAnswersList(
            index: currentQuestionIndex, answers: ['"${option.optionText}"']);
      } else {
        // Add new answer entry
        answers.add(SubmitQuizAnswersList(
            index: currentQuestionIndex, answers: ['"${option.optionText}"']));
      }
    }
  }

  void onDisable() {
    toast(CustomStrings.please_select_answer);
  }

  void nextQuizQuestion() {
    submitQuizDetails();
    if (currentQuestionIndex < quizDetails.questions.length - 1) {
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
    if (quizDetails.hasTimeLimit) {
      cancelTimer();
    }
    submitQuizDetails();
    Navigation.pushNamedArgs(quizResultScreenTemp, {
      CustomStrings.questions.toLowerCase(): quizDetails.questions,
      "quizDetails": quizDetails,
      "courseId": widget.courseId,
      "sectionId": widget.sectionId,
      "lessonId": widget.lessonId,
      "quizId": widget.quizDetails.id,
    });
  }
}
