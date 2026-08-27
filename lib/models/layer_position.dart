class LayerPosition {
  const LayerPosition({
    required this.dx,
    required this.dy,
    this.isAuto = true,
  });

  final double dx;
  final double dy;
  final bool isAuto;

  LayerPosition copyWith({double? dx, double? dy, bool? isAuto}) {
    return LayerPosition(
      dx: dx ?? this.dx,
      dy: dy ?? this.dy,
      isAuto: isAuto ?? this.isAuto
    );
  }
}