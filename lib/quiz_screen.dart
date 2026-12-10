import 'package:against/progress.dart';
import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

const _teal = Color(0xFF00897B);

class Question {
  const Question(this.q, this.answers, this.correct, this.explain);
  final String q;
  final List<String> answers;
  final int correct; // 0 = A
  final String explain;
}

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key, required this.title, required this.questions,
      required this.progress, this.onChanged});
  final String title;
  final List<Question> questions;
  final DeckProgress progress;
  final VoidCallback? onChanged;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final _scroll = ScrollController();
  final _confetti = ConfettiController(duration: const Duration(seconds: 2));

  DeckProgress get p => widget.progress;
  Question get q => widget.questions[p.numb - 1];
  int get total => widget.questions.length;

  @override
  void dispose() {
    _scroll.dispose();
    _confetti.dispose();
    super.dispose();
  }

  void _update(VoidCallback change) {
    setState(() {
      change();
      p.total = total;
      if (p.score > p.bestScore) p.bestScore = p.score;
    });
    widget.onChanged?.call();
  }

  void _answer(int i) {
    if (p.answered) return;
    final ok = i == q.correct;
    ok ? HapticFeedback.lightImpact() : HapticFeedback.heavyImpact();
    _update(() {
      p.answered = true;
      p.selected = i;
      p.streak = ok ? p.streak + 1 : 0;
      if (ok) p.score++;
    });
    // bring the explanation into view on small phones
    Future.delayed(const Duration(milliseconds: 150), () {
      if (!mounted || !_scroll.hasClients) return;
      _scroll.animateTo(_scroll.position.maxScrollExtent,
          duration: const Duration(milliseconds: 500), curve: Curves.easeOut);
    });
  }

  void _next() {
    if (p.numb < total) {
      _update(() {
        p.numb++;
        p.answered = false;
        p.selected = null;
      });
      if (_scroll.hasClients) _scroll.jumpTo(0);
    } else {
      _update(() => p.finished = true);
      if (p.score / total >= 0.5) _confetti.play();
    }
  }

  void _restart() => _update(() {
        p.numb = 1;
        p.score = 0;
        p.streak = 0;
        p.answered = false;
        p.selected = null;
        p.finished = false;
      });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        title: Text(widget.title,
            style: const TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          if (p.streak >= 2)
            Center(
              child: Padding(
                padding: const EdgeInsets.only(right: 16),
                child: Text("🔥 ${p.streak}",
                        style: const TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold))
                    .animate(key: ValueKey(p.streak))
                    .scale(duration: 400.ms, curve: Curves.elasticOut),
              ),
            ),
        ],
      ),
      body: p.finished ? _result() : _question(),
      // pinned button: always reachable, never under the system bar
      bottomNavigationBar: p.finished
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: _teal,
                    minimumSize: const Size.fromHeight(54),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                  ),
                  onPressed: p.answered ? _next : null,
                  child: Text(
                      p.numb == total ? "Finish" : "Next Question",
                      style: const TextStyle(
                          fontSize: 17, fontWeight: FontWeight.bold)),
                ),
              ),
            ),
    );
  }

  Widget _question() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Question ${p.numb} of $total"),
                Text("Score: ${p.score}",
                    style: const TextStyle(
                        color: _teal, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 8),
            TweenAnimationBuilder<double>(
              tween: Tween(end: p.done / total),
              duration: 500.ms,
              builder: (_, v, __) => LinearProgressIndicator(
                value: v,
                minHeight: 10,
                borderRadius: BorderRadius.circular(10),
                color: _teal,
                backgroundColor: _teal.withValues(alpha: 0.18),
              ),
            ),
          ]),
        ),
        Expanded(
          child: AnimatedSwitcher(
            duration: 350.ms,
            transitionBuilder: (child, a) => FadeTransition(
              opacity: a,
              child: SlideTransition(
                position: Tween(begin: const Offset(0.08, 0), end: Offset.zero)
                    .animate(a),
                child: child,
              ),
            ),
            child: SingleChildScrollView(
              key: ValueKey(p.numb),
              // only the active page gets the controller
              primary: false,
              controller: _scroll,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(q.q,
                      style: const TextStyle(
                          fontSize: 22,
                          height: 1.3,
                          fontWeight: FontWeight.bold)),
                  const SizedBox(height: 18),
                  for (var i = 0; i < q.answers.length; i++) _option(i),
                  if (p.answered) _explanation(),
                ],
              ),
            ),
            // drop the old page at once so two views never share _scroll
            layoutBuilder: (current, _) => current!,
          ),
        ),
      ],
    );
  }

  Widget _option(int i) {
    final right = p.answered && i == q.correct;
    final wrong = p.answered && i == p.selected && !right;
    final dim = p.answered && !right && !wrong;
    final color = right
        ? Colors.green.shade700
        : wrong
            ? Colors.red.shade700
            : Colors.grey.shade300;

    Widget tile = AnimatedContainer(
      duration: 300.ms,
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: right
            ? Colors.green.withValues(alpha: 0.18)
            : wrong
                ? Colors.red.withValues(alpha: 0.18)
                : dim
                    ? Colors.grey.withValues(alpha: 0.18)
                    : Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color, width: 1.5),
      ),
      child: Material(
        color: Colors.transparent,
        child: ListTile(
          onTap: () => _answer(i),
          title: Text("${'ABCD'[i]}.  ${q.answers[i]}",
              style: TextStyle(
                  fontSize: 17, color: dim ? Colors.grey : null)),
          trailing: right || wrong
              ? Icon(right ? Icons.check : Icons.close, color: color)
              : null,
        ),
      ),
    );

    if (wrong) return tile.animate().shakeX(hz: 5, amount: 5);
    if (right) {
      return tile.animate().scaleXY(begin: 0.96, curve: Curves.easeOutBack);
    }
    return tile;
  }

  Widget _explanation() {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      decoration: const BoxDecoration(boxShadow: [
        BoxShadow(
            color: Color(0x22000000), blurRadius: 14, offset: Offset(0, 6)),
      ]),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            border: const Border(left: BorderSide(color: _teal, width: 5)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Explanation",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
              const SizedBox(height: 6),
              Text(q.explain,
                  style: const TextStyle(fontSize: 15, height: 1.45)),
            ],
          ),
        ),
      ),
    ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.3, end: 0);
  }

  Widget _result() {
    final ratio = p.score / total;
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(children: [
              CircularPercentIndicator(
                radius: 90,
                lineWidth: 16,
                percent: ratio,
                animation: true,
                animationDuration: 1200,
                circularStrokeCap: CircularStrokeCap.round,
                progressColor: _teal,
                backgroundColor: _teal.withValues(alpha: 0.18),
                center: Text("${p.score}/$total",
                    style: const TextStyle(
                        fontSize: 38,
                        fontWeight: FontWeight.bold,
                        color: _teal)),
              ),
              const SizedBox(height: 24),
              Text(
                  ratio == 1
                      ? "Perfect! 🏆"
                      : ratio >= 0.5
                          ? "Well done! 🎉"
                          : "Try again 💪",
                  style: const TextStyle(
                      fontSize: 28, fontWeight: FontWeight.bold)),
              const SizedBox(height: 32),
              FilledButton(
                style: FilledButton.styleFrom(
                    backgroundColor: _teal,
                    minimumSize: const Size.fromHeight(52)),
                onPressed: _restart,
                child: const Text("Restart Deck"),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Back to Decks"),
              ),
            ]),
          ),
        ),
        ConfettiWidget(
          confettiController: _confetti,
          blastDirectionality: BlastDirectionality.explosive,
          numberOfParticles: 25,
        ),
      ],
    );
  }
}
