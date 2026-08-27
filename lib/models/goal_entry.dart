import 'player.dart';

class GoalEntry {
  const GoalEntry({
    required this.scorer,
    this.assist,
  });

  final Player scorer;
  final Player? assist;
}