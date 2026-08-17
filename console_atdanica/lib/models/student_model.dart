enum Gender { male, female, nonBinary }

class Student {
  Student({
    required this.name,
    required this.gender,
    required this.studentId,
    required this.age,
    required this.yearOfBirth,
    required this.college,
  })  : assert(studentId.length == 15, 'Student ID must be 15 digits'),
        assert(studentId.startsWith('24000'), 'Student ID must start with 24000'),
        assert(age >= 18 && age <= 22, 'Age must be between 18 and 22');

  final String name;
  final Gender gender;
  final String studentId;
  final int age;
  final int yearOfBirth;
  final String college;

  String get genderLabel {
    switch (gender) {
      case Gender.male:
        return 'Male';
      case Gender.female:
        return 'Female';
      case Gender.nonBinary:
        return 'Non-Binary';
    }
  }

  @override
  String toString() {
    return 'Student(name: $name, gender: ${genderLabel}, studentId: $studentId, age: $age, yearOfBirth: $yearOfBirth, college: $college)';
  }
}
