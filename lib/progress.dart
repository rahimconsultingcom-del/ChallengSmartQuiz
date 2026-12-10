class DeckProgress {
  int numb = 1; // current question number
  int score = 0; // correct answers in the current run
  bool answered = false; // current question already answered
  int? selected; // chosen answer index of the current question
  bool finished = false;
  int bestScore = 0;
  int streak = 0; // correct answers in a row
  int total = 10;

  bool get started => numb > 1 || answered || finished || bestScore > 0;
  int get done => finished ? total : (numb - 1) + (answered ? 1 : 0);
  double get percent => total == 0 ? 0 : done / total;

  Map<String, dynamic> toJson() => {'n': numb, 's': score, 'a': answered,
        'sel': selected, 'f': finished, 'b': bestScore, 'k': streak};

  void load(Map<String, dynamic> j) {
    numb = j['n'];
    score = j['s'];
    answered = j['a'];
    selected = j['sel'];
    finished = j['f'];
    bestScore = j['b'];
    streak = j['k'];
  }
}
