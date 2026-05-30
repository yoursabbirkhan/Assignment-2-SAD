import 'dart:math';

int? generateRandom() {
	// randomly return 100 or null
	final rnd = Random();
	return rnd.nextBool() ? 100 : null;
}

void main() {
	// status cannot be null; default to 0 if generateRandom() returns null
	int status = generateRandom() ?? 0;
	print('status: $status');
}

