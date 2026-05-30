import 'dart:io';

void main() async {
  final file = File('names.txt');

  // Ensure the file has your name first.
  if (!await file.exists()) {
    await file.writeAsString('My Name\n');
  }

  // Append a friend's name.
  await file.writeAsString('Friend Name\n', mode: FileMode.append);

  print('Appended friend\'s name to names.txt');
}
