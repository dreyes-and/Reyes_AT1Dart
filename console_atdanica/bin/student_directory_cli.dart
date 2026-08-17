import 'dart:io';

import 'package:riverpod/riverpod.dart';
import 'package:console_atdanica/student_directory_app.dart';

void main() {
  final container = ProviderContainer();
  final studentController = container.read(studentControllerProvider);

  print('=============================================');
  print(' STUDENT DIRECTORY APPLICATION ');
  print('=============================================');

  final count = studentController.studentCount;
  print('Total students loaded: $count');

  stdout.write('Enter a student ID to search (example: 240000000000010): ');
  final studentId = stdin.readLineSync()?.trim() ?? '';

  if (studentId.isNotEmpty) {
    print('\n${studentController.getStudentSummary(studentId)}');
  } else {
    print('\nNo student ID entered. Showing the first student instead.');
    print(studentController.allStudents.first);
  }

  print('=============================================');
  print(studentController.getCollegeSummary('College of Engineering'));
  print(studentController.getGenderSummary(Gender.male));
  print(studentController.getAgeRangeSummary(18, 22));

  container.dispose();
}

