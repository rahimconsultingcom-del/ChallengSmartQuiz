import 'package:against/decks.dart';
import 'package:against/quiz_screen.dart';
import 'package:against/store.dart';
import 'package:flutter/material.dart';

void openDeck(BuildContext context, Deck d) {
  store.opened(d.id);
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => QuizScreen(
        title: d.title,
        questions: d.questions,
        progress: store.progress[d.id]!,
        onChanged: () => store.saveDeck(d.id),
      ),
    ),
  );
}

class DeckCard extends StatelessWidget {
  const DeckCard(this.deck, {super.key});
  final Deck deck;

  @override
  Widget build(BuildContext context) {
    final p = store.progress[deck.id]!;
    final c = Theme.of(context).colorScheme;
    return Card(
      color: c.surface,
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          Row(children: [
            CircleAvatar(
              radius: 26,
              backgroundColor: c.primary.withValues(alpha: 0.14),
              child: Icon(deck.icon, color: c.primary),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(deck.title,
                      style: const TextStyle(
                          fontSize: 17, fontWeight: FontWeight.bold)),
                  Text(
                      '${deck.questions.length} questions, best ${p.bestScore}'),
                ],
              ),
            ),
            FilledButton(
              onPressed: () => openDeck(context, deck),
              child: Text(p.finished
                  ? 'Result'
                  : p.started && p.done > 0
                      ? 'Continue'
                      : 'Start'),
            ),
          ]),
          const SizedBox(height: 12),
          Row(children: [
            Expanded(
              child: LinearProgressIndicator(
                value: p.percent,
                minHeight: 8,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            const SizedBox(width: 10),
            Text('${(p.percent * 100).round()}%'),
          ]),
        ]),
      ),
    );
  }
}
