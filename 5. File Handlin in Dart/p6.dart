import 'dart:io';

void main() {
  final file = File('hello_copy.txt');

  if (!file.existsSync()) {
    file.writeAsStringSync('This file will be deleted.');
    print('Created hello_copy.txt for deletion.');
  }

  file.deleteSync();
  print('Deleted hello_copy.txt');
}
