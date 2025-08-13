import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:plainboard/domain/workspace/model/workspace_id.dart';
import 'package:plainboard/domain/workspace/model/workspace_name.dart';
import 'package:plainboard/domain/workspace/model/workspace_path.dart';

part 'workspace.freezed.dart';

@freezed
abstract class Workspace with _$Workspace {
  const factory Workspace({
    required WorkspaceId id,
    required WorkspaceName name,
    required WorkspacePath path,
  }) = _Workspace;
}
