import 'dart:async';

//////////////////////////////////////////////////////////
// MAIN FUNCTION
//////////////////////////////////////////////////////////

Future<void> main() async {
  print("========== EXERCISE 1 ==========");
  await exercise1();

  print("\n========== EXERCISE 2 ==========");
  await exercise2();

  print("\n========== EXERCISE 3 ==========");
  exercise3();

  await Future.delayed(Duration(seconds: 1));

  print("\n========== EXERCISE 4 ==========");
  await exercise4();

  print("\n========== EXERCISE 5 ==========");
  exercise5();
}

//////////////////////////////////////////////////////////
// EXERCISE 1 – Product Model & Repository
//////////////////////////////////////////////////////////

class Product {
  int id;
  String name;
  double price;

  Product({
    required this.id,
    required this.name,
    required this.price,
  });

  @override
  String toString() {
    return 'Product(id: $id, name: $name, price: \$${price.toStringAsFixed(2)})';
  }
}

class ProductRepository {
  final List<Product> _products = [
    Product(id: 1, name: "Laptop", price: 1500),
    Product(id: 2, name: "Mouse", price: 25),
  ];

  final StreamController<Product> _controller =
  StreamController<Product>.broadcast();

  Future<List<Product>> getAll() async {
    await Future.delayed(Duration(seconds: 1));
    return _products;
  }

  Stream<Product> liveAdded() {
    return _controller.stream;
  }

  void addProduct(Product product) {
    _products.add(product);
    _controller.add(product);
  }

  void dispose() {
    _controller.close();
  }
}

Future<void> exercise1() async {
  ProductRepository repo = ProductRepository();

  repo.liveAdded().listen((product) {
    print("New product added: $product");
  });

  print("Loading products...");

  List<Product> products = await repo.getAll();

  for (var product in products) {
    print(product);
  }

  repo.addProduct(
    Product(id: 3, name: "Keyboard", price: 50),
  );

  repo.addProduct(
    Product(id: 4, name: "Monitor", price: 300),
  );

  await Future.delayed(Duration(seconds: 1));

  repo.dispose();
}

//////////////////////////////////////////////////////////
// EXERCISE 2 – User Repository with JSON
//////////////////////////////////////////////////////////

class User {
  String name;
  String email;

  User({
    required this.name,
    required this.email,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      name: json['name'],
      email: json['email'],
    );
  }

  @override
  String toString() {
    return 'User(name: $name, email: $email)';
  }
}

class UserRepository {
  Future<List<User>> fetchUsers() async {
    await Future.delayed(Duration(seconds: 2));

    List<Map<String, dynamic>> jsonData = [
      {
        "name": "Alice",
        "email": "alice@gmail.com",
      },
      {
        "name": "Bob",
        "email": "bob@gmail.com",
      }
    ];

    return jsonData.map((json) => User.fromJson(json)).toList();
  }
}

Future<void> exercise2() async {
  UserRepository repo = UserRepository();

  print("Fetching users...");

  List<User> users = await repo.fetchUsers();

  for (var user in users) {
    print(user);
  }
}

//////////////////////////////////////////////////////////
// EXERCISE 3 – Async + Microtask Debugging
//////////////////////////////////////////////////////////

void exercise3() {
  print("Start");

  scheduleMicrotask(() {
    print("Microtask executed");
  });

  Future(() {
    print("Future callback executed");
  });

  print("End");

}

//////////////////////////////////////////////////////////
// EXERCISE 4 – Stream Transformation
//////////////////////////////////////////////////////////

Future<void> exercise4() async {
  Stream<int> numbers =
  Stream.fromIterable([1, 2, 3, 4, 5]);

  Stream<int> transformed =
  numbers.map((n) => n * n).where((n) => n % 2 == 0);

  await for (var value in transformed) {
    print("Received: $value");
  }

}

//////////////////////////////////////////////////////////
// EXERCISE 5 – Factory Constructors & Cache
//////////////////////////////////////////////////////////

class Settings {
  static final Settings _instance = Settings._internal();

  Settings._internal();

  factory Settings() {
    return _instance;
  }
}

void exercise5() {
  Settings a = Settings();
  Settings b = Settings();

  print("Are both instances identical?");
  print(identical(a, b));

}