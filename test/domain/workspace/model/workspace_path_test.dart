import 'package:flutter_test/flutter_test.dart';
import 'package:plainboard/domain/workspace/model/workspace_path.dart';

void main() {
  group('WorkspacePath: ', () {
    group('when constructing a WorkspacePath', () {
      group('with an empty path', () {
        test('should throw an ArgumentError', () {
          expect(() => WorkspacePath(''), throwsA(isA<ArgumentError>()));
        });
      });

      group('with a valid path', () {
        test('should successfully construct the WorkspacePath', () {
          const validPath = '/home/user/workspace';
          final workspacePath = WorkspacePath(validPath);

          expect(workspacePath.value, equals(validPath));
          expect(workspacePath.toString(), equals(validPath));
        });
      });

      group('with spaces before and after the path', () {
        test(
          'should successfully construct the WorkspacePath with the path trimmed',
          () {
            const pathWithSpaces = '   /home/user/workspace   ';
            const expectedTrimmed = '/home/user/workspace';
            final workspacePath = WorkspacePath(pathWithSpaces);

            expect(workspacePath.value, equals(expectedTrimmed));
            expect(workspacePath.toString(), equals(expectedTrimmed));
          },
        );
      });

      group('with different path formats', () {
        test('should support Unix-style paths', () {
          const unixPath = '/home/user/documents';
          final workspacePath = WorkspacePath(unixPath);

          expect(workspacePath.value, equals(unixPath));
        });

        test('should support Windows-style paths', () {
          const windowsPath = 'C:\\Users\\user\\Documents';
          final workspacePath = WorkspacePath(windowsPath);

          expect(workspacePath.value, equals(windowsPath));
        });

        test('should support relative paths', () {
          const relativePath = './workspace';
          final workspacePath = WorkspacePath(relativePath);

          expect(workspacePath.value, equals(relativePath));
        });
      });

      group('equality and hash code', () {
        test('should support equality comparison', () {
          final path1 = WorkspacePath('/home/user/workspace');
          final path2 = WorkspacePath('/home/user/workspace');
          final path3 = WorkspacePath('/different/path');

          expect(path1 == path2, isTrue);
          expect(path1 == path3, isFalse);
          expect(path1.hashCode, equals(path2.hashCode));
          expect(path1.hashCode, isNot(equals(path3.hashCode)));
        });
      });
    });
  });
}
