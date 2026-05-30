void main() {
  // Declare an age variable and assign null value using ?
  int? age = null;
  
  print('Age: $age');
  
  // Using the ?. operator (null coalescing assignment)
  age ??= 25;
  print('Age after ??= : $age');
  
  // Resetting to null
  age = null;
  print('Age reset: $age');
  
  // Using ?. with a method
  String? ageString = age?.toString();
  print('Age as string: $ageString');
}
