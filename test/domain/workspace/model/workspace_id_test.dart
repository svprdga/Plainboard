import 'package:flutter_test/flutter_test.dart';
import 'package:plainboard/domain/workspace/model/workspace_id.dart';

void main() {
  group('WorkspaceId: ', () {
    group('when constructing a WorkspaceId', () {
      test('should successfully generate a unique UUID', () {
        final workspaceId = WorkspaceId();
        
        expect(workspaceId.value, isNotEmpty);
        expect(workspaceId.value.length, equals(36));
        expect(workspaceId.toString(), equals(workspaceId.value));
      });

      test('should generate different UUIDs on multiple calls', () {
        final id1 = WorkspaceId();
        final id2 = WorkspaceId();
        
        expect(id1.value, isNot(equals(id2.value)));
        expect(id1, isNot(equals(id2)));
      });

      test('should generate valid UUID format', () {
        final workspaceId = WorkspaceId();
        final uuidPattern = RegExp(
          r'^[0-9a-f]{8}-[0-9a-f]{4}-[1-5][0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$',
          caseSensitive: false,
        );
        
        expect(uuidPattern.hasMatch(workspaceId.value), isTrue);
      });

      test('should support equality comparison', () {
        final id1 = WorkspaceId();
        final id2 = WorkspaceId();
        
        expect(id1 == id1, isTrue);
        expect(id1 == id2, isFalse);
        expect(id1.hashCode, equals(id1.hashCode));
        expect(id1.hashCode, isNot(equals(id2.hashCode)));
      });
    });
  });
}