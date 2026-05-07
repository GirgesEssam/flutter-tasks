void main() {


  Set<String> students = {"Ali", "Mina", "John"};

  addStudent(students, "Mark");
  addStudent(students, "Ali");

  print("Students Recursively:");
  printStudents(students.toList(), 0);

  print("\nUsing Lambda Expression:");
  students.forEach((student) => print(student));

  Set<String> newStudents = {"Peter", "Sam"};

  Set<String> allStudents = {
    ...students,
    ...newStudents,
  };

  print("\nAfter Merge:");
  allStudents.forEach((student) => print(student));

  Map<String, List<double>> studentCourses = {};

  addCourse(studentCourses, "girges", "Math", grade: 90);
  addCourse(studentCourses, "girges", "Physics", grade: 80);

  addCourse(studentCourses, "mina", "Biology", grade: 70);
  addCourse(studentCourses, "mina", "Chemistry", grade: 85);

  addCourse(studentCourses, "john", "Chemistry", grade: 75);
  addCourse(studentCourses, "john", "Chemistry", grade: 65);

  print("\nAverage Grades:");

  studentCourses.forEach((student, grades) {
    double avg = averageGrade(grades);

    print(
        "$student => Average Grade: ${avg.toStringAsFixed(2)}");
  });
}

void addStudent(Set<String> students, String name) {
  students.add(name);
}


void printStudents(List<String> students, int index) {
  if (index >= students.length) {
    return;
  }

  print(students[index]);

  printStudents(students, index + 1);
}


void addCourse(
  Map<String, List<double>> data,
  String studentName,
  String courseName, {
  double grade = 0,
}) {
  if (!data.containsKey(studentName)) {
    data[studentName] = [];
  }

  data[studentName]!.add(grade);
}

double averageGrade(List<double> grades) {
  if (grades.isEmpty) {
    return 0;
  }

  double total =
      grades.reduce((a, b) => a + b);

  return total / grades.length;
}