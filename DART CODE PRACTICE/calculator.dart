import 'dart:io'; //GIVE ACCESS TO "stdin"(keyboard input) AND "stdout"(screen output)

void main() {
  print('=== Simple Calculator ==='); //
  
  while (true) {
    try {
      // Get first number
      stdout.write('Enter first number: ');    //ASK USER OFR FIRST NUMBER //Write  print text without adding new line
      String? input1 = stdin.readLineSync();   //Waits for user to type something and press Enter, then stores it
      if (input1 == null || input1.isEmpty) {  //input1 == null = checks if nothing was entered (like pressing Ctrl+C)
                                               //input1.isEmpty = checks if user just pressed Enter without typing anything
        print('Invalid input. Please try again.');
        continue;//continue;Skips the rest of this loop iteration and starts over from the beginning
                //Effect: Goes back to line 6 and starts asking for input again
      }
      
      double num1 = double.parse(input1);// Converts the text input into a number   double.parse() = function that converts text to numbers
      
      // Get operation
      stdout.write('Enter operation (+, -, *, /) or "quit" to exit: ');//Asks user what math operation they want to do
      //Details: Shows the valid options and how to exit the program
      String? operation = stdin.readLineSync();//Reads the operation symbol from the user
      
      if (operation == null || operation.isEmpty) {//Checks if operation input is invalid (same logic as line 11)
        print('Invalid operation. Please try again.');//What they do: Same as lines 12-14 - show error and start over
        continue;
      }
      
      // Check if user wants to quit
      if (operation.toLowerCase() == 'quit') {
        print('Thank you for using the calculator!');
        break;//Exits the while loop (ends the program)
//Different from continue: continue restarts the loop, break exits it completely
      }
      
      // Validate operation
      if (!['+', '-', '*', '/'].contains(operation)) {
        print('Invalid operation. Please use +, -, *, or /');
        continue;
      }
      
      // Get second number
      stdout.write('Enter second number: ');
      String? input2 = stdin.readLineSync();
      if (input2 == null || input2.isEmpty) {
        print('Invalid input. Please try again.');
        continue;
      }
      
      double num2 = double.parse(input2);
      
      // Perform calculation
      double result = calculate(num1, num2, operation);
      
      // Display result
      print('Result: $num1 $operation $num2 = $result');
      print(''); // Empty line for better readability
      
    } catch (e) {
      if (e is FormatException) {
        print('Error: Please enter valid numbers.');
      } else if (e is DivisionByZeroException) {
        print('Error: ${e.message}');
      } else {
        print('An unexpected error occurred: $e');
      }
      print(''); // Empty line
    }
  }
}

double calculate(double num1, double num2, String operation) {
  switch (operation) {
    case '+':
      return num1 + num2;
    case '-':
      return num1 - num2;
    case '*':
      return num1 * num2;
    case '/':
      if (num2 == 0) {
        throw DivisionByZeroException('Cannot divide by zero!');
      }
      return num1 / num2;
    default:
      throw ArgumentError('Invalid operation: $operation');
  }
}

// Custom exception for division by zero
class DivisionByZeroException implements Exception {
  final String message;
  
  DivisionByZeroException(this.message);
  
  @override
  String toString() => 'DivisionByZeroException: $message';
}