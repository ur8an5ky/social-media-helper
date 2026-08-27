import 'goal_entry.dart';
import 'layer_position.dart';
import 'player.dart';
import 'text_style_config.dart';

sealed class Layer {
  const Layer({
    required this.id,
    required this.position,
    required this.style,
  });

  final String id;
  final LayerPosition position;
  final TextStyleConfig style;
}

class SimpleTextLayer extends Layer {
  const SimpleTextLayer({
    required super.id,
    required super.position,
    required super.style,
    required this.text,
  });

  final String text;
}

class RosterListLayer extends Layer {
  const RosterListLayer({
    required super.id,
    required super.position,
    required super.style,
    required this.players,
    this.header = '',
    this.playersPerLine = 4,
  });

  final String header;
  final List<Player> players;
  final int playersPerLine;
}

class GoalScorersLayer extends Layer {
  const GoalScorersLayer({
    required super.id,
    required super.position,
    required super.style,
    required this.goals,
  });

  final List<GoalEntry> goals;
}