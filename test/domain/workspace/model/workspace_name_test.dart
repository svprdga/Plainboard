import 'package:flutter_test/flutter_test.dart';
import 'package:plainboard/domain/workspace/model/workspace_name.dart';

void main() {
  group('WorkspaceName: ', () {
    group('when constructing a WorkspaceName', () {
      group('with an empty name', () {
        test('should throw an ArgumentError', () {
          expect(() => WorkspaceName(''), throwsA(isA<ArgumentError>()));
        });
      });

      group('with an invalid name range', () {
        test('should throw an ArgumentError', () {
          final longName = 'a' * 101;
          expect(() => WorkspaceName(longName), throwsA(isA<ArgumentError>()));
        });
      });

      group('with an name included in the valid range', () {
        test('should successfully construct the WorkspaceName', () {
          const validName = 'My Workspace';
          final workspaceName = WorkspaceName(validName);

          expect(workspaceName.value, equals(validName));
          expect(workspaceName.toString(), equals(validName));
        });
      });

      group('with spaces before and after the name', () {
        test(
          'should successfully construct the WorkspaceName with the name trimmed',
          () {
            const nameWithSpaces = '   My Workspace   ';
            const expectedTrimmed = 'My Workspace';
            final workspaceName = WorkspaceName(nameWithSpaces);

            expect(workspaceName.value, equals(expectedTrimmed));
            expect(workspaceName.toString(), equals(expectedTrimmed));
          },
        );
      });
    });
  });
}
