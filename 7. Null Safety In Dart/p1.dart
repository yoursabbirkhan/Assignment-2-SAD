
// Purpose of the `?` operator in Dart null safety:
// 1. Type nullable marker: Placing `?` after a type makes the type nullable.
//    Example: `String? name;` means `name` can be a String or null.
// 2. Null-aware access (`?.`): Safely call methods or access properties on
//    an object that might be null. If the object is null, the expression
//    evaluates to null instead of throwing.
//    Example: `person?.name`.
// 3. Null-aware index/assignment (`?[]`, `?=` etc.) and other null-aware
//    operators exist, but the primary uses are the nullable type marker and
//    the null-aware access operator.

void main() {
	String? maybeText; // nullable String
	print(maybeText); // prints: null

	// null-aware access
	Person? p;
	print(p?.greet()); // safe: prints null instead of throwing
}

class Person {
	String greet() => 'hello';
}
