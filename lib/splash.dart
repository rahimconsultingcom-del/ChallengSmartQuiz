import 'package:against/FirstPage.dart';
import 'package:flutter/material.dart';


class _Word {
  final String text;
  final List<Color>? colors; // 
  const _Word(this.text, [this.colors]);
}

const _tarekColors = [Color(0xFF00E5FF), Color(0xFF7C4DFF), Color(0xFFFF2D95)];
const _leaderColors = [Color(0xFFFFD600), Color(0xFFFF6D00), Color(0xFFFF1744)];

const _lines = [
  [_Word("Welcome "), _Word("To", _tarekColors), _Word(" My")],
  [_Word("First "), _Word("App", _leaderColors), _Word("!")],
];

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> with TickerProviderStateMixin {
  // letters appearing one by one
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 3400),
  );

  // moving colour shine on the highlighted words
  late final AnimationController _shine = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2400),
  )..repeat();

  bool _went = false;

  @override
  void initState() {
    super.initState();
    _c.forward().whenComplete(() async {
      await Future.delayed(const Duration(milliseconds: 1000));
      _go();
    });
  }

  void _go() {
    if (_went || !mounted) return;
    _went = true;
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 700),
        pageBuilder: (_, __, ___) => const First(),
        transitionsBuilder: (_, anim, __, child) =>
            FadeTransition(opacity: anim, child: child),
      ),
    );
  }

  @override
  void dispose() {
    _c.dispose();
    _shine.dispose();
    super.dispose();
  }

  Widget _letter(String ch, int i, int total, double fs, Color color) {
    if (ch == ' ') return SizedBox(width: fs * 0.32);

    final start = (i / total) * 0.62;
    final end = start + 0.2;

    return AnimatedBuilder(
      animation: _c,
      builder: (context, _) {
        final t = Interval(start, end, curve: Curves.easeOutCubic)
            .transform(_c.value);
        return Opacity(
          opacity: t,
          child: Transform.translate(
            offset: Offset(0, (1 - t) * fs * 0.5),
            child: Transform.scale(
              scale: 0.5 + 0.5 * t,
              child: Text(
                ch,
                style: TextStyle(
                  fontSize: fs,
                  fontWeight: FontWeight.w900,
                  color: color,
                  height: 1.1,
                  letterSpacing: 1,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    // font size that always fits the longest line on any phone
    final fs = ((w - 48) / 7.6).clamp(28.0, 72.0).toDouble();

    final total = _lines
        .expand((l) => l)
        .fold<int>(0, (s, wd) => s + wd.text.length);

    int idx = 0;
    final lineWidgets = <Widget>[];

    for (final line in _lines) {
      final words = <Widget>[];

      for (final word in line) {
        final hot = word.colors != null;
        final letters = <Widget>[];

        for (final ch in word.text.split('')) {
          letters.add(_letter(
            ch,
            idx,
            total,
            fs,
            hot ? Colors.white : const Color(0xFFEDEDF7),
          ));
          idx++;
        }

        final row = Row(mainAxisSize: MainAxisSize.min, children: letters);

        if (!hot) {
          words.add(row);
        } else {
          words.add(
            AnimatedBuilder(
              animation: _shine,
              child: row,
              builder: (context, child) => ShaderMask(
                blendMode: BlendMode.srcIn,
                shaderCallback: (rect) => LinearGradient(
                  colors: word.colors!,
                  begin: Alignment(-1 + _shine.value * 4, 0),
                  end: Alignment(1 + _shine.value * 4, 0),
                  tileMode: TileMode.mirror,
                ).createShader(rect),
                child: child,
              ),
            ),
          );
        }
      }

      lineWidgets.add(
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(mainAxisSize: MainAxisSize.min, children: words),
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFF07070F),
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _go, // tap to skip
        child: Stack(
          children: [
            // soft colourful glow behind the text
            const Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment(0, -0.1),
                    radius: 0.9,
                    colors: [Color(0x553A1C71), Color(0x00000000)],
                  ),
                ),
              ),
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    lineWidgets[0],
                    SizedBox(height: fs * 0.15),
                    lineWidgets[1],
                    const SizedBox(height: 28),
                    // accent line that grows at the end
                    AnimatedBuilder(
                      animation: _c,
                      builder: (context, _) {
                        final t = Interval(0.75, 1.0, curve: Curves.easeOut)
                            .transform(_c.value);
                        return FractionallySizedBox(
                          widthFactor: 0.55 * t,
                          child: Container(
                            height: 4,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(4),
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xFF00E5FF),
                                  Color(0xFF7C4DFF),
                                  Color(0xFFFF2D95),
                                  Color(0xFFFFD600),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}