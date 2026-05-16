# Tiny Budget Battle

A small Flutter casual game prototype: survive 30 days by balancing money, happiness, and stability.

## Game loop

Each day presents a simple life-money event. Pick one of three choices:

- Keep enough money to avoid going broke
- Keep happiness above zero
- Keep stability above zero
- Survive 30 days and beat your score

## Why this game

The rules are easy, rounds are short, and every choice has a clear tradeoff. It is designed as a lightweight “one more try” mobile game that can later grow with unlockable cities, event decks, achievements, and daily challenges.

## Run

```bash
flutter pub get
flutter run
```

## Verify

```bash
dart format lib test
flutter analyze
flutter test
```

## Version

Initial release: `1.0.0+1`
