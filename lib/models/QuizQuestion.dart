class QuizQuestion {
  final String text;
  final List<String> answers;

  QuizQuestion(this.text, this.answers);

  List<String> getShuffledAnswers() {
    final shuffkedList = List.of(answers);
    shuffkedList.shuffle();
    return shuffkedList;
  }
}
