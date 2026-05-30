
int nullToZero(int? value) => value ?? 0;

void main() {
	// Example usages
	print(nullToZero(null)); // 0
	print(nullToZero(5));    // 5
}
