import '../models/student_model.dart';
import '../services/app_logger.dart';
import '../services/student_directory_service.dart';

class StudentDirectoryController {
  StudentDirectoryController(this._studentService, this._loggerService);

  final StudentDirectoryService _studentService;
  final AppLogger _loggerService;

  List<Student> get allStudents => _studentService.getAllStudents();

  int get studentCount => _studentService.getStudentCount();

  String getStudentSummary(String studentId) {
    _loggerService.log('Searching for student with ID $studentId');
    final student = _studentService.getStudentById(studentId);
    if (student == null) {
      return 'Student with ID $studentId was not found.';
    }
    return _studentService.formatStudentInfo(student);
  }

  String getCollegeSummary(String college) {
    _loggerService.log('Building college summary for $college');
    final students = _studentService.getStudentsByCollege(college);
    return 'Found ${students.length} students in $college.';
  }

  String getGenderSummary(Gender gender) {
    _loggerService.log('Getting gender summary for ${gender.name}');
    final students = _studentService.getStudentsByGender(gender);
    return 'Found ${students.length} ${gender.name} student(s).';
  }

  String getAgeRangeSummary(int minAge, int maxAge) {
    _loggerService.log('Getting age range summary for $minAge-$maxAge');
    final students = _studentService.getStudentsByAgeRange(minAge, maxAge);
    return 'Found ${students.length} students aged between $minAge and $maxAge.';
  }
}
