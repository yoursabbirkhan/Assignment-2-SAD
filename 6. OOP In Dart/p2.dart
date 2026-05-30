class House {
  int id;
  String name;
  double price;

  House(this.id, this.name, this.price);

  @override
  String toString() {
    return 'House(id: $id, name: $name, price: \$${price.toStringAsFixed(2)})';
  }
}

void main() {
  var house1 = House(1, 'Maple Villa', 125000.0);
  var house2 = House(2, 'Oak Residence', 175500.5);
  var house3 = House(3, 'Pine Cottage', 98000.75);

  var houses = [house1, house2, house3];

  for (var house in houses) {
    print(house);
  }
}
