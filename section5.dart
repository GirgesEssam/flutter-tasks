import 'dart:io';

class Person {
  String name;
  int _age;
  
  Person(this.name, this._age);

  int get age => _age;

  set age(int value) {
    if (value > 0) {
      _age = value;
    } else {
      print("Invalid age");
    }
  }

  static String universityName = "Sohag University";
}

class Employee extends Person {
  double salary;

  Employee(String name, int age, this.salary)
      : super(name, age);

  void showInfo() {
    print("Name: $name");
    print("Age: $age");
    print("Salary: $salary");
  }
}

abstract class Skills {
  void programming();

  void communication();
}

class Developer extends Employee implements Skills {
  String language;

  Developer(
    String name,
    int age,
    double salary,
    this.language,
  ) : super(name, age, salary);

  @override
  void programming() {
    print(
        "Programming skill: $language developer");
  }

  @override
  void communication() {
    print(
        "Communication skill: Good team communication");
  }
}

void main() {
  stdout.write("Enter Name: ");
  String name = stdin.readLineSync()!;

  stdout.write("Enter Age: ");
  int age = int.parse(stdin.readLineSync()!);

  stdout.write("Enter Salary: ");
  double salary =
      double.parse(stdin.readLineSync()!);

  stdout.write("Enter Programming Language: ");
  String language = stdin.readLineSync()!;

  Developer dev = Developer(
    name,
    age,
    salary,
    language,
  );

  print("\nUniversity: ${Person.universityName}");

  dev.showInfo();

  dev.programming();

  dev.communication();
}