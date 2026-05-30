// Declare nullable types in Dart using a trailing '?'
// Example: int? means an integer that can be null.

void main() {
	int? maybeNumber = null; // nullable int
	String? maybeText = 'Hello'; // nullable String

	print(maybeNumber); // prints: null
	print(maybeText);   // prints: Hello

	// Use null-aware operators to safely work with nullable values
	print(maybeNumber ?? 0); // prints 0 when maybeNumber is null
	print(maybeText?.length); // prints length or null
}
