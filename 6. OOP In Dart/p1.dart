class Laptop {
  int id;
  String name;
  int ram;

  Laptop({required this.id, required this.name, required this.ram});

  void printDetails() {
    print('Laptop id: $id, name: $name, ram: ${ram}GB');
  }
}

void main() {
  var laptop1 = Laptop(id: 1, name: 'Dell Inspiron', ram: 8);
  var laptop2 = Laptop(id: 2, name: 'HP Pavilion', ram: 16);
  var laptop3 = Laptop(id: 3, name: 'MacBook Air', ram: 8);

  laptop1.printDetails();
  laptop2.printDetails();
  laptop3.printDetails();
}
