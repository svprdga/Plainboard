class WorkspaceName {
  static const int minLength = 1;
  static const int maxLength = 100;

  final String value;

  factory WorkspaceName(String input) {
    final trimmed = input.trim();
    
    if (trimmed.isEmpty) {
      throw ArgumentError('WorkspaceName cannot be empty');
    }
    
    if (trimmed.length < minLength) {
      throw ArgumentError('WorkspaceName must be at least $minLength character long');
    }
    
    if (trimmed.length > maxLength) {
      throw ArgumentError('WorkspaceName cannot exceed $maxLength characters');
    }
    
    return WorkspaceName._(trimmed);
  }

  const WorkspaceName._(this.value);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          (other is WorkspaceName && other.value == value);

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}