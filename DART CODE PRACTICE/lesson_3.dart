// String, Literals and String interpolation

// what are literals?
// various ways to write String Literals
//String interpolation
 void main(){

  //Literals
  var isCool = true;
  int x = 2;
  "John";
  4.5;

  // Various ways to define String Literals in Dart
  String s1 = 'Single';
  String s2 = "double";
  String s3 = 'It\'s easy'; // try to remove [ \ ]
  String s4 = "It' easy";

  String s5 = 'this is going to be very lonh String. '
               'this is just a sample string demo in dart programming';

  // String interpolation
  String name = "kevin";
  
  print("my name is $name"); // dont use curly bracket because here we only use one variable name
  print("you can also use this: my name is ${name.length}");

  // INTERPOLATION IS ALSO APLICABLE INTO int, double

  int a = 10;
  int b = 20;

  print("the sum of a and b is ${a + b}");
  // OR YOU CAN ALSO USE THIS
  print("the sum of $a and $b is ${a + b}");
}