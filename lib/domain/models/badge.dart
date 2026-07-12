enum BadgeKind { streak, points }

class BadgeDefinition {
  final String key;
  final String name;
  final BadgeKind kind;
  final int threshold;

  const BadgeDefinition({
    required this.key,
    required this.name,
    required this.kind,
    required this.threshold,
  });
}
