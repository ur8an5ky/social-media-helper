class Player {
  const Player({
    required this.id,
    required this.name,
    required this.number,
    this.isGoalkeeper = false,
  });

  final String id;
  final String name;
  final int number;
  final bool isGoalkeeper;
}