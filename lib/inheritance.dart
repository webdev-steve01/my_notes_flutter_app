class Animal {
  // Animal({required this.age});
  // final int age;

  void move() {
    print("Animal moves");
  }
}

class Dog extends Animal {
  Dog({required this.breed});
  final String breed;

  @override
  void move() {
    // TODO: implement move
    super.move();
  }

  @override
  bool operator ==(covariant Dog other) {
    // TODO: implement ==
    return other.breed == breed;
  }

  @override
  // TODO: implement hashCode
  int get hashCode => breed.hashCode;

  void bark() {
    print("Woof!");
  }
}

extension Run on Dog {
  void run() {
    print("Dog $breed is running");
  }
}

// final poodle = Dog(breed: "Poodle");

class Person {
  final String firstName;
  final String lastName;

  Person(this.firstName, this.lastName);
}

//! extension - most useful
extension FullName on Person {
  String get fullName => "$firstName $lastName";
}

// * future
Future<int> heavyFeature(int a) {
  return Future.delayed(Duration(seconds: 3), () => a * 2);
}

// * streams
Stream<String> getName() {
  return Stream.periodic(const Duration(seconds: 1), (value) {
    return 'foo';
  });
}

// * generators
Iterable<int> getOneTwoThree() sync* {
  // return [1,2,3];
  yield 1;
  yield 2;
  yield 3;
}

// * generics
// TODO learn generics
class Pair<A, B> {
  final A value1;
  final B value2;

  Pair(this.value1, this.value2);
}
