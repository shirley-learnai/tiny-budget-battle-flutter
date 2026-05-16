import 'dart:math';

import 'package:flutter/material.dart';

void main() => runApp(const TinyBudgetBattleApp());

const _green = Color(0xFF10B981);
const _teal = Color(0xFF0D9488);
const _ink = Color(0xFF172033);
const _muted = Color(0xFF64748B);
const _bg = Color(0xFFF7F8FB);
const _danger = Color(0xFFEF4444);
const _amber = Color(0xFFF59E0B);

class TinyBudgetBattleApp extends StatelessWidget {
  const TinyBudgetBattleApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Tiny Budget Battle',
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: _teal),
      scaffoldBackgroundColor: _bg,
      useMaterial3: true,
      fontFamily: 'Arial',
    ),
    home: const GameScreen(),
  );
}

enum ChoiceKind { need, joy, smart, risky }

class BudgetEvent {
  const BudgetEvent({
    required this.title,
    required this.emoji,
    required this.description,
    required this.choices,
  });

  final String title;
  final String emoji;
  final String description;
  final List<BudgetChoice> choices;
}

class BudgetChoice {
  const BudgetChoice({
    required this.label,
    required this.money,
    required this.happiness,
    required this.stability,
    required this.kind,
  });

  final String label;
  final int money;
  final int happiness;
  final int stability;
  final ChoiceKind kind;
}

class GameState {
  const GameState({
    required this.day,
    required this.money,
    required this.happiness,
    required this.stability,
    required this.streak,
    required this.event,
    required this.log,
    required this.gameOver,
  });

  final int day;
  final int money;
  final int happiness;
  final int stability;
  final int streak;
  final BudgetEvent event;
  final List<String> log;
  final bool gameOver;

  int get score => money + happiness * 12 + stability * 10 + streak * 18;

  GameState copyWith({
    int? day,
    int? money,
    int? happiness,
    int? stability,
    int? streak,
    BudgetEvent? event,
    List<String>? log,
    bool? gameOver,
  }) => GameState(
    day: day ?? this.day,
    money: money ?? this.money,
    happiness: happiness ?? this.happiness,
    stability: stability ?? this.stability,
    streak: streak ?? this.streak,
    event: event ?? this.event,
    log: log ?? this.log,
    gameOver: gameOver ?? this.gameOver,
  );
}

final _events = <BudgetEvent>[
  BudgetEvent(
    title: 'Lunch invite',
    emoji: '🍜',
    description:
        'Friends ask you out for lunch. You want to join, but payday is still far away.',
    choices: [
      BudgetChoice(
        label: 'Eat out together',
        money: -18,
        happiness: 10,
        stability: -3,
        kind: ChoiceKind.joy,
      ),
      BudgetChoice(
        label: 'Choose hawker food',
        money: -7,
        happiness: 5,
        stability: 2,
        kind: ChoiceKind.smart,
      ),
      BudgetChoice(
        label: 'Skip and save',
        money: 0,
        happiness: -6,
        stability: 5,
        kind: ChoiceKind.need,
      ),
    ],
  ),
  BudgetEvent(
    title: 'Flash sale',
    emoji: '🛍️',
    description: 'A limited-time sale pops up. The discount looks tempting.',
    choices: [
      BudgetChoice(
        label: 'Buy it now',
        money: -45,
        happiness: 12,
        stability: -10,
        kind: ChoiceKind.risky,
      ),
      BudgetChoice(
        label: 'Wait 24 hours',
        money: 0,
        happiness: -2,
        stability: 6,
        kind: ChoiceKind.smart,
      ),
      BudgetChoice(
        label: 'Buy only essentials',
        money: -12,
        happiness: 3,
        stability: 2,
        kind: ChoiceKind.need,
      ),
    ],
  ),
  BudgetEvent(
    title: 'Side gig',
    emoji: '💼',
    description:
        'A quick freelance task appears. It takes energy but pays today.',
    choices: [
      BudgetChoice(
        label: 'Take the gig',
        money: 55,
        happiness: -6,
        stability: 8,
        kind: ChoiceKind.smart,
      ),
      BudgetChoice(
        label: 'Rest tonight',
        money: 0,
        happiness: 8,
        stability: -2,
        kind: ChoiceKind.joy,
      ),
      BudgetChoice(
        label: 'Negotiate better pay',
        money: 35,
        happiness: -2,
        stability: 4,
        kind: ChoiceKind.risky,
      ),
    ],
  ),
  BudgetEvent(
    title: 'Transport choice',
    emoji: '🚕',
    description:
        'You are almost late. A taxi is faster, but public transport is cheaper.',
    choices: [
      BudgetChoice(
        label: 'Take taxi',
        money: -24,
        happiness: 5,
        stability: -6,
        kind: ChoiceKind.joy,
      ),
      BudgetChoice(
        label: 'Take MRT',
        money: -3,
        happiness: -2,
        stability: 5,
        kind: ChoiceKind.smart,
      ),
      BudgetChoice(
        label: 'Walk part way',
        money: 0,
        happiness: -4,
        stability: 7,
        kind: ChoiceKind.need,
      ),
    ],
  ),
  BudgetEvent(
    title: 'Unexpected bill',
    emoji: '🧾',
    description:
        'A bill arrives earlier than expected. Ignoring it may hurt stability.',
    choices: [
      BudgetChoice(
        label: 'Pay full bill',
        money: -60,
        happiness: -5,
        stability: 12,
        kind: ChoiceKind.need,
      ),
      BudgetChoice(
        label: 'Pay minimum',
        money: -25,
        happiness: -2,
        stability: 2,
        kind: ChoiceKind.risky,
      ),
      BudgetChoice(
        label: 'Delay payment',
        money: 0,
        happiness: 3,
        stability: -14,
        kind: ChoiceKind.risky,
      ),
    ],
  ),
  BudgetEvent(
    title: 'Free fun',
    emoji: '🌳',
    description: 'You find a free weekend event. It costs almost nothing.',
    choices: [
      BudgetChoice(
        label: 'Go enjoy it',
        money: -4,
        happiness: 10,
        stability: 3,
        kind: ChoiceKind.smart,
      ),
      BudgetChoice(
        label: 'Stay home',
        money: 0,
        happiness: 2,
        stability: 5,
        kind: ChoiceKind.need,
      ),
      BudgetChoice(
        label: 'Invite friends after',
        money: -22,
        happiness: 14,
        stability: -4,
        kind: ChoiceKind.joy,
      ),
    ],
  ),
];

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  final _rng = Random();
  late GameState state;
  int bestScore = 0;

  @override
  void initState() {
    super.initState();
    state = _newGame();
  }

  GameState _newGame() => GameState(
    day: 1,
    money: 260,
    happiness: 55,
    stability: 55,
    streak: 0,
    event: _events[_rng.nextInt(_events.length)],
    log: const [r'Day 1: Start with $260. Survive 30 days.'],
    gameOver: false,
  );

  void _choose(BudgetChoice choice) {
    if (state.gameOver) return;
    final nextMoney = state.money + choice.money;
    final nextHappy = (state.happiness + choice.happiness).clamp(0, 100);
    final nextStability = (state.stability + choice.stability).clamp(0, 100);
    final smartPick =
        choice.kind == ChoiceKind.smart || choice.kind == ChoiceKind.need;
    final nextStreak = smartPick ? state.streak + 1 : 0;
    final nextDay = state.day + 1;
    final failed = nextMoney < 0 || nextHappy <= 0 || nextStability <= 0;
    final finished = nextDay > 30;
    final gameOver = failed || finished;
    final newLog = [
      'Day ${state.day}: ${choice.label} (${_signed(choice.money)}, happy ${_signed(choice.happiness)}, stable ${_signed(choice.stability)})',
      ...state.log,
    ].take(6).toList();

    setState(() {
      state = state.copyWith(
        day: finished ? 30 : nextDay,
        money: nextMoney,
        happiness: nextHappy,
        stability: nextStability,
        streak: nextStreak,
        event: _events[_rng.nextInt(_events.length)],
        log: newLog,
        gameOver: gameOver,
      );
      if (state.score > bestScore) bestScore = state.score;
    });
  }

  void _restart() => setState(() => state = _newGame());

  @override
  Widget build(BuildContext context) {
    final won =
        state.gameOver &&
        state.day == 30 &&
        state.money >= 0 &&
        state.happiness > 0 &&
        state.stability > 0;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            _HeroCard(state: state, bestScore: bestScore),
            const SizedBox(height: 14),
            if (state.gameOver)
              _GameOverCard(won: won, score: state.score, onRestart: _restart)
            else
              _EventCard(event: state.event, onChoose: _choose),
            const SizedBox(height: 14),
            _StatsCard(state: state),
            const SizedBox(height: 14),
            _LogCard(log: state.log),
          ],
        ),
      ),
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.state, required this.bestScore});

  final GameState state;
  final int bestScore;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(22),
    decoration: BoxDecoration(
      gradient: const LinearGradient(colors: [_teal, _green]),
      borderRadius: BorderRadius.circular(26),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Tiny Budget Battle',
          style: TextStyle(color: Colors.white70, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 4),
        Text(
          'Day ${state.day} / 30',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 34,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _HeroMetric(label: 'Score', value: '${state.score}'),
            ),
            Expanded(
              child: _HeroMetric(label: 'Best', value: '$bestScore'),
            ),
            Expanded(
              child: _HeroMetric(
                label: 'Smart streak',
                value: '${state.streak}',
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

class _HeroMetric extends StatelessWidget {
  const _HeroMetric({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
      Text(
        value,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.w800,
        ),
      ),
    ],
  );
}

class _EventCard extends StatelessWidget {
  const _EventCard({required this.event, required this.onChoose});

  final BudgetEvent event;
  final ValueChanged<BudgetChoice> onChoose;

  @override
  Widget build(BuildContext context) => _Panel(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(event.emoji, style: const TextStyle(fontSize: 44)),
        Text(
          event.title,
          style: const TextStyle(
            color: _ink,
            fontSize: 24,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          event.description,
          style: const TextStyle(color: _muted, height: 1.35),
        ),
        const SizedBox(height: 16),
        ...event.choices.map(
          (choice) =>
              _ChoiceButton(choice: choice, onTap: () => onChoose(choice)),
        ),
      ],
    ),
  );
}

class _ChoiceButton extends StatelessWidget {
  const _ChoiceButton({required this.choice, required this.onTap});

  final BudgetChoice choice;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Material(
      color: _choiceColor(choice.kind).withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      choice.label,
                      style: const TextStyle(
                        color: _ink,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${_signed(choice.money)} money · ${_signed(choice.happiness)} happy · ${_signed(choice.stability)} stable',
                      style: const TextStyle(color: _muted, fontSize: 12),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: _muted),
            ],
          ),
        ),
      ),
    ),
  );
}

class _StatsCard extends StatelessWidget {
  const _StatsCard({required this.state});

  final GameState state;

  @override
  Widget build(BuildContext context) => _Panel(
    child: Column(
      children: [
        _StatBar(
          label: 'Money',
          value: state.money,
          max: 500,
          color: _green,
          prefix: r'$',
        ),
        const SizedBox(height: 12),
        _StatBar(
          label: 'Happiness',
          value: state.happiness,
          max: 100,
          color: _amber,
        ),
        const SizedBox(height: 12),
        _StatBar(
          label: 'Stability',
          value: state.stability,
          max: 100,
          color: _teal,
        ),
      ],
    ),
  );
}

class _StatBar extends StatelessWidget {
  const _StatBar({
    required this.label,
    required this.value,
    required this.max,
    required this.color,
    this.prefix = '',
  });

  final String label;
  final int value;
  final int max;
  final Color color;
  final String prefix;

  @override
  Widget build(BuildContext context) {
    final progress = (value / max).clamp(0.0, 1.0);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  color: _ink,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            Text(
              '$prefix$value',
              style: TextStyle(
                color: value < 20 ? _danger : _ink,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
        const SizedBox(height: 7),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 10,
            color: color,
            backgroundColor: color.withValues(alpha: 0.14),
          ),
        ),
      ],
    );
  }
}

class _LogCard extends StatelessWidget {
  const _LogCard({required this.log});

  final List<String> log;

  @override
  Widget build(BuildContext context) => _Panel(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Recent choices',
          style: TextStyle(
            color: _ink,
            fontSize: 18,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 10),
        ...log.map(
          (line) => Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Text(
              line,
              style: const TextStyle(color: _muted, fontSize: 12),
            ),
          ),
        ),
      ],
    ),
  );
}

class _GameOverCard extends StatelessWidget {
  const _GameOverCard({
    required this.won,
    required this.score,
    required this.onRestart,
  });

  final bool won;
  final int score;
  final VoidCallback onRestart;

  @override
  Widget build(BuildContext context) => _Panel(
    child: Column(
      children: [
        Text(won ? '🏆' : '💸', style: const TextStyle(fontSize: 54)),
        Text(
          won ? 'You survived the month!' : 'Budget broken!',
          style: const TextStyle(
            color: _ink,
            fontSize: 24,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 8),
        Text('Final score: $score', style: const TextStyle(color: _muted)),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            onPressed: onRestart,
            child: const Text('Play again'),
          ),
        ),
      ],
    ),
  );
}

class _Panel extends StatelessWidget {
  const _Panel({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(22),
      boxShadow: const [
        BoxShadow(
          color: Color(0x0F000000),
          blurRadius: 14,
          offset: Offset(0, 6),
        ),
      ],
    ),
    child: child,
  );
}

Color _choiceColor(ChoiceKind kind) => switch (kind) {
  ChoiceKind.need => _teal,
  ChoiceKind.joy => _amber,
  ChoiceKind.smart => _green,
  ChoiceKind.risky => _danger,
};

String _signed(int value) => value >= 0 ? '+$value' : '$value';
