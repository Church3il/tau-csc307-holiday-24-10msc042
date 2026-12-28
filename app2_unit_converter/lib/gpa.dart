// Check this scale against TAU's handbook
const gradePoints = {'A': 5, 'B': 4, 'C': 3, 'D': 2, 'E': 1, 'F': 0};

class Course {
  Course(this.name, this.units, this.grade);
  final String name;
  final int units;
  final String grade;
}

double calculateGpa(List<Course> courses) {
  var units = 0;
  var points = 0;
  for (final c in courses) {
    units += c.units;
    points += c.units * gradePoints[c.grade]!;
  }
  return units == 0 ? 0 : points / units;
}
