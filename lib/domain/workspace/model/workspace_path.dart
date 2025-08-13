class WorkspacePath {
  final String value;

  factory WorkspacePath(String input) {
    final trimmed = input.trim();

    if (trimmed.isEmpty) {
      throw ArgumentError('WorkspacePath cannot be empty');
    }

    return WorkspacePath._(trimmed);
  }

  const WorkspacePath._(this.value);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkspacePath && other.value == value);

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}
