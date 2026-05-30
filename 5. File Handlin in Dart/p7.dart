import 'dart:io';

class Student {
  final String name;
  final int age;
  final String address;

  Student(this.name, this.age, this.address);

  String toCsv() => '$name,$age,$address';

  @override
  String toString() => 'Name: $name, Age: $age, Address: $address';
}

Future<void> main() async {
  final file = File('students.csv');

  final students = [
    Student('Alice', 20, '123 Main St'),
    Student('Bob', 22, '456 Oak Ave'),
    Student('Charlie', 19, '789 Pine Rd'),
  ];

  final buffer = StringBuffer();
  buffer.writeln('name,age,address');
  for (final student in students) {
    buffer.writeln(student.toCsv());
  }

  await file.writeAsString(buffer.toString());
  print('CSV data written to ${file.path}');

  final lines = await file.readAsLines();
  print('\nContents of students.csv:');

  if (lines.isNotEmpty) {
    for (var i = 0; i < lines.length; i++) {
      if (i == 0) {
        print('Header: ${lines[i]}');
        continue;
      }
      final parts = lines[i].split(',');
      if (parts.length >= 3) {
        final student = Student(parts[0], int.parse(parts[1]), parts.sublist(2).join(','));
        print(student);
      }
    }
  }
}
