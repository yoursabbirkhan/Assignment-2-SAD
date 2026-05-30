import 'dart:io';

Future<void> main() async {
  final source = File('hello.txt');
  final destination = File('hello_copy.txt');

  if (!await source.exists()) {
    print('Source file does not exist.');
    return;
  }

  await source.copy(destination.path);
  print('File copied to hello_copy.txt');
}
