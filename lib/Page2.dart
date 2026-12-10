import 'package:against/deck_card.dart';
import 'package:against/decks.dart';
import 'package:against/store.dart';
import 'package:flutter/material.dart';

class Page2 extends StatefulWidget {
  const Page2({super.key});

  @override
  State<Page2> createState() => _Page2State();
}

class _Page2State extends State<Page2> {
  int tab = 0;
  String search = '';
  String category = 'All';

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: store,
        builder: (context, _) => Scaffold(
          body: SafeArea(
            child: IndexedStack(index: tab, children: [_home(), _settings()]),
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: tab,
            onDestinationSelected: (i) => setState(() => tab = i),
            destinations: const [
              NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
              NavigationDestination(
                  icon: Icon(Icons.settings), label: 'Settings'),
            ],
          ),
        ),
      );

  Widget _title(String t) => Padding(
        padding: const EdgeInsets.only(top: 20, bottom: 10),
        child: Text(t,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      );

  Widget _home() {
    final shown = decks
        .where((d) =>
            (category == 'All' || d.category == category) &&
            d.title.toLowerCase().contains(search.toLowerCase()))
        .toList();
    final recent = [
      for (final id in store.recent) ...decks.where((d) => d.id == id)
    ];
    final active = recent.where((d) {
      final p = store.progress[d.id]!;
      return !p.finished && p.done > 0;
    }).toList();

    return ListView(padding: const EdgeInsets.all(16), children: [
      Row(children: [
        Expanded(
          child: Text(
              store.name.isEmpty ? 'Hello 👋' : 'Hello, ${store.name} 👋',
              style:
                  const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
        ),
        GestureDetector(
          onTap: () => setState(() => tab = 1),
          child: CircleAvatar(
            child: store.name.isEmpty
                ? const Icon(Icons.person)
                : Text(store.name.characters.first.toUpperCase()),
          ),
        ),
      ]),
      const SizedBox(height: 16),
      TextField(
        onChanged: (v) => setState(() => search = v),
        decoration: InputDecoration(
          hintText: 'Search quizzes',
          prefixIcon: const Icon(Icons.search),
          filled: true,
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide.none),
        ),
      ),
      if (active.isNotEmpty) ...[
        _title('Continue learning'),
        Card(
          color: const Color(0xFF14284B),
          child: ListTile(
            textColor: Colors.white,
            iconColor: Colors.white,
            leading: Icon(active.first.icon),
            title: Text(active.first.title),
            subtitle: Text(
                '${store.progress[active.first.id]!.done} of ${active.first.questions.length} answered'),
            trailing: const Icon(Icons.play_circle, size: 36),
            onTap: () => openDeck(context, active.first),
          ),
        ),
      ],
      _title('Categories'),
      Wrap(spacing: 8, children: [
        for (final c in ['All', ...decks.map((d) => d.category)])
          ChoiceChip(
            label: Text(c),
            selected: category == c,
            onSelected: (_) => setState(() => category = c),
          ),
      ]),
      _title('My quiz decks'),
      if (shown.isEmpty)
        const Padding(
          padding: EdgeInsets.all(24),
          child: Center(child: Text('No quizzes match your search.')),
        ),
      for (final d in shown) DeckCard(d),
      if (recent.isNotEmpty) ...[
        _title('Recently played'),
        for (final d in recent.take(3))
          ListTile(
            leading: Icon(d.icon),
            title: Text(d.title),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => openDeck(context, d),
          ),
      ],
    ]);
  }

  Widget _settings() => ListView(padding: const EdgeInsets.all(16), children: [
        _title('Settings'),
        TextFormField(
          initialValue: store.name,
          onChanged: store.setName,
          decoration: const InputDecoration(
              labelText: 'Your name', border: OutlineInputBorder()),
        ),
        SwitchListTile(
          title: const Text('Dark mode'),
          value: store.dark,
          onChanged: store.setDark,
        ),
      ]);
}
