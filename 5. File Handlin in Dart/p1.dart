import 'dart:io';

void main() {
  final file = File('hello.txt');
  file.writeAsStringSync('Sabbi\n', mode: FileMode.append, flush: true);
  print('Name added to hello.txt');
}
