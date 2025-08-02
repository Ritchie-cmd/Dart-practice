# Dart Syntax Guide

## Basic Structure
```dart
void main() {
    // Entry point of the program
    print('Hello, World!');
}
```

## Variables and Data Types

### Variable Declaration
```dart
// Explicit type
int age = 25;
String name = 'John';
double height = 5.9;
bool isStudent = true;

// Type inference (var)
var city = 'New York';  // String inferred
var count = 10;         // int inferred

// Final and const
final String country = 'USA';     // Runtime constant
const double pi = 3.14159;        // Compile-time constant
```

### Basic Data Types
```dart
int number = 42;
double decimal = 3.14;
String text = 'Hello';
bool flag = true;
List<int> numbers = [1, 2, 3];
Map<String, int> ages = {'Alice': 30, 'Bob': 25};
```

## Functions

### Basic Function
```dart
void greet() {
    print('Hello!');
}

// Function with parameters
void greetUser(String name) {
    print('Hello, $name!');
}

// Function with return value
int add(int a, int b) {
    return a + b;
}

// Arrow function (single expression)
int multiply(int a, int b) => a * b;
```

### Optional Parameters
```dart
// Optional positional parameters
void greet(String name, [String? title]) {
    print('Hello, ${title ?? ''} $name');
}

// Named parameters
void createUser({required String name, int age = 0}) {
    print('User: $name, Age: $age');
}
```

## Control Flow

### If-Else
```dart
if (age >= 18) {
    print('Adult');
} else if (age >= 13) {
    print('Teenager');
} else {
    print('Child');
}
```

### Loops
```dart
// For loop
for (int i = 0; i < 5; i++) {
    print(i);
}

// For-in loop
for (String item in ['apple', 'banana', 'cherry']) {
    print(item);
}

// While loop
int count = 0;
while (count < 3) {
    print(count);
    count++;
}

// Do-while loop
do {
    print('Executed at least once');
} while (false);
```

### Switch Statement
```dart
switch (grade) {
    case 'A':
        print('Excellent');
        break;
    case 'B':
        print('Good');
        break;
    default:
        print('Try harder');
}
```

## Collections

### Lists
```dart
List<int> numbers = [1, 2, 3];
numbers.add(4);
numbers.remove(2);
print(numbers[0]);  // Access by index
```

### Maps
```dart
Map<String, int> scores = {
    'Alice': 95,
    'Bob': 87
};
scores['Charlie'] = 92;
print(scores['Alice']);
```

### Sets
```dart
Set<String> fruits = {'apple', 'banana', 'cherry'};
fruits.add('date');
```

## Classes and Objects

### Basic Class
```dart
class Person {
    String name;
    int age;
    
    // Constructor
    Person(this.name, this.age);
    
    // Named constructor
    Person.baby(this.name) : age = 0;
    
    // Method
    void introduce() {
        print('Hi, I\'m $name and I\'m $age years old');
    }
    
    // Getter
    String get info => '$name ($age years old)';
    
    // Setter
    set updateAge(int newAge) {
        if (newAge >= 0) age = newAge;
    }
}

// Usage
Person person = Person('Alice', 25);
person.introduce();
```

### Inheritance
```dart
class Student extends Person {
    String school;
    
    Student(String name, int age, this.school) : super(name, age);
    
    @override
    void introduce() {
        super.introduce();
        print('I study at $school');
    }
}
```

## String Interpolation
```dart
String name = 'Alice';
int age = 25;

print('Hello, $name');              // Simple interpolation
print('Next year you\'ll be ${age + 1}');  // Expression interpolation
```

## Null Safety
```dart
String? nullableName;           // Can be null
String nonNullableName = 'Bob'; // Cannot be null

// Null-aware operators
String result = nullableName ?? 'Default';  // If null, use 'Default'
int? length = nullableName?.length;         // Safe navigation
nullableName!.toUpperCase();                // Force unwrap (use carefully)
```

## Operators

### Arithmetic
```dart
int a = 10, b = 3;
print(a + b);   // Addition: 13
print(a - b);   // Subtraction: 7
print(a * b);   // Multiplication: 30
print(a / b);   // Division: 3.333...
print(a ~/ b);  // Integer division: 3
print(a % b);   // Modulo: 1
```

### Comparison
```dart
print(a == b);  // Equal
print(a != b);  // Not equal
print(a > b);   // Greater than
print(a < b);   // Less than
print(a >= b);  // Greater or equal
print(a <= b);  // Less or equal
```

### Logical
```dart
print(true && false);  // AND: false
print(true || false);  // OR: true
print(!true);          // NOT: false
```

## Exception Handling
```dart
try {
    int result = 10 ~/ 0;  // This will throw an exception
} catch (e) {
    print('Error: $e');
} finally {
    print('This always executes');
}
```

## Import and Libraries
```dart
import 'dart:io';        // Core library
import 'dart:math';      // Math library
import 'package:http/http.dart' as http;  // External package

// Using imported functions
print(sqrt(16));         // From dart:math
stdout.write('Hello');   // From dart:io
```

## Async Programming
```dart
// Future (similar to Promise in JavaScript)
Future<String> fetchData() async {
    await Future.delayed(Duration(seconds: 2));
    return 'Data loaded';
}

// Using async/await
void main() async {
    String data = await fetchData();
    print(data);
}
```

## Comments
```dart
// Single line comment

/*
Multi-line
comment
*/

/// Documentation comment
/// Used for generating documentation
```

## Key Syntax Rules
- Statements end with semicolons (`;`)
- Code blocks use curly braces (`{}`)
- Case-sensitive
- Variables must be declared before use
- Strong typing with type inference support
- Null safety by default (since Dart 2.12)