class Questions {
  final String question;
  final String answer;
  final String selected_answer;
  final List<String> options;

  Questions({
    required this.question,
    required this.answer,
    required this.options,
    required this.selected_answer,
  });

  Questions copywith({
    String? question,
    String? answer,
    String? selected_answer,
    List<String>? options,
  }) {
    return Questions(
        question: question ?? this.question,
        answer: answer ?? this.answer,
        options: options ?? this.options,
        selected_answer: selected_answer ?? this.selected_answer);
  }
}
