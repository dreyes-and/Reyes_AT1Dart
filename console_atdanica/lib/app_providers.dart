import 'package:riverpod/riverpod.dart';

import 'controllers/student_directory_controller.dart';
import 'data/student_directory_data.dart';
import 'models/student_model.dart';
import 'services/app_logger.dart';
import 'services/student_directory_service.dart';

final loggerServiceProvider = Provider<AppLogger>((ref) => AppLogger());

final studentsProvider = Provider<List<Student>>((ref) => studentDirectoryData);

final studentServiceProvider = Provider<StudentDirectoryService>((ref) {
  final students = ref.watch(studentsProvider);
  return StudentDirectoryService(students);
});

final studentControllerProvider = Provider<StudentDirectoryController>((ref) {
  final studentService = ref.read(studentServiceProvider);
  final logger = ref.read(loggerServiceProvider);
  return StudentDirectoryController(studentService, logger);
});

final studentCountProvider = Provider<int>((ref) {
  final students = ref.watch(studentsProvider);
  return students.length;
});

final studentByIdProvider = Provider.family<Student?, String>((ref, studentId) {
  final students = ref.watch(studentsProvider);
  for (final student in students) {
    if (student.studentId == studentId) {
      return student;
    }
  }
  return null;
});