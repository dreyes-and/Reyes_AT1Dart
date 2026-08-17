import 'package:console_atdanica/student_directory_app.dart';
import 'package:test/test.dart';

void main() {
  group('StudentDirectoryApp', () {
    final service = StudentDirectoryService(studentDirectoryData);

    test('loads a full student directory', () {
      expect(service.getStudentCount(), 30);
    });

    test('finds a student by exact ID', () {
      final student = service.getStudentById('240000000000010');
      expect(student, isNotNull);
      expect(student!.name, 'Jasper Morales');
      expect(student.college, 'College of Architecture');
    });

    test('formats the student summary clearly', () {
      final student = service.getStudentById('240000000000015');
      final summary = service.formatStudentInfo(student!);
      expect(summary, contains('Name: Olivia Penaranda'));
      expect(summary, contains('College: College of Tourism and Hospitality Management'));
    });
  });
}
