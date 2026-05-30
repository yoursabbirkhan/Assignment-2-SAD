class Camera {
  // Private properties
  late int _id;
  late String _brand;
  late String _color;
  late double _price;

  // Getters
  int get id => _id;
  String get brand => _brand;
  String get color => _color;
  double get price => _price;

  // Setters
  set id(int value) => _id = value;
  set brand(String value) => _brand = value;
  set color(String value) => _color = value;
  set price(double value) => _price = value;

  // Constructor
  Camera(int id, String brand, String color, double price) {
    _id = id;
    _brand = brand;
    _color = color;
    _price = price;
  }

  // Method to display camera details
  void displayDetails() {
    print('Camera ID: $_id');
    print('Brand: $_brand');
    print('Color: $_color');
    print('Price: \$$_price');
    print('---');
  }
}

void main() {
  // Create 3 objects of Camera
  Camera camera1 = Camera(1, 'Canon', 'Black', 1299.99);
  Camera camera2 = Camera(2, 'Nikon', 'Silver', 1099.99);
  Camera camera3 = Camera(3, 'Sony', 'Black', 1399.99);

  // Print details of all cameras
  print('Camera Details:\n');
  camera1.displayDetails();
  camera2.displayDetails();
  camera3.displayDetails();

  // Example of using setters
  print('After modification:\n');
  camera1.price = 1199.99;
  camera1.displayDetails();
}
