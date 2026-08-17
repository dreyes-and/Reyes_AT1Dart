import '../models/student_model.dart';

class StudentDirectoryService {
  StudentDirectoryService(this._students);

  final List<Student> _students;

  List<Student> getAllStudents() => List.unmodifiable(_students);

  int getStudentCount() => _students.length;

  Student? getStudentById(String studentId) {
    for (final student in _students) {
      if (student.studentId == studentId) {
        return student;
      }
    }
    return null;
  }

  List<Student> getStudentsByCollege(String college) {
    return _students.where((student) => student.college == college).toList();
  }

  List<Student> getStudentsByGender(Gender gender) {
    return _students.where((student) => student.gender == gender).toList();
  }

  List<Student> getStudentsByAgeRange(int minAge, int maxAge) {
    return _students.where((student) => student.age >= minAge && student.age <= maxAge).toList();
  }

  String formatStudentInfo(Student student) {
    return '''
Name: ${student.name}
Gender: ${student.genderLabel}
Student ID: ${student.studentId}
Age: ${student.age}
Year of Birth: ${student.yearOfBirth}
College: ${student.college}
''';
  }
}
