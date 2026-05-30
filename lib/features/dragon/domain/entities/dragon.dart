class Dragon {
  final int currentXp;
  final int level;
  final int stage;

  const Dragon({
    this.currentXp = 0,
    this.level = 1,
    this.stage = 1,
  });

  Dragon copyWith({
    int? currentXp,
    int? level,
    int? stage,
  }) {
    return Dragon(
      currentXp: currentXp ?? this.currentXp,
      level: level ?? this.level,
      stage: stage ?? this.stage,
    );
  }
}
