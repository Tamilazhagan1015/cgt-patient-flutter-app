class QuestionnaireItem {
  final String question;
  final String expectedAnswer;

  QuestionnaireItem({required this.question, required this.expectedAnswer});

  factory QuestionnaireItem.fromJson(Map<String, dynamic> json) {
    return QuestionnaireItem(
      question: json['question'],
      expectedAnswer: json['expectedAnswer'],
    );
  }
}
