import 'package:uuid/uuid.dart';

class WorkspaceId {
  static const _uuid = Uuid();
  
  final String value;

  factory WorkspaceId() {
    return WorkspaceId._(_uuid.v4());
  }

  const WorkspaceId._(this.value);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          (other is WorkspaceId && other.value == value);

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}