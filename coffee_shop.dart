import 'dart:io';

  class Customer {
    String firstName;
    String lastName;
    String email;
    int phoneNumber;
    String password;

    Customer( this.firstName, this.lastName, this.email, this.phoneNumber, this.password);
  }
  List<Customer> customers = [];

      void main(){

  menu();

}


  void menu(){
    while(true){
      print("\n=====WELCOME TO COFFEE SHOP=====");      
      print("========================");
      print("[1] REGISTER");
      print("[2] LOGIN");
      print("[0] BACK TO MENU");
      print("=========================");

      stdout.write(": ");

      int choose = int.parse(stdin.readLineSync()!);

      if( choose == 1){
        menuRegister();
      }else if(choose == 2){
        menuLogin();
      }else if(choose == 0){
        break;
      }else{
        print("Invalid Choice: ");
      }
    }
  }
  
    void menuRegister(){
      print("=====REGISTRATION=====\n");

      stdout.write("First Name: ");
      String firstName = stdin.readLineSync()!;

      stdout.write("last NAME: ");
      String lastName = stdin.readLineSync()!;

      stdout.write("EMAIL: ");
      String email = stdin.readLineSync()!;

      stdout.write("Phone Number: ");
      int phoneNumber = int.parse(stdin.readLineSync()!);

      stdout.write("PASSWORD: ");
      String password = stdin.readLineSync()!;

      stdout.write("Confirm password: ");
      String confirm_password = stdin.readLineSync()!;

      if(password != confirm_password){
        print("password dont match!! please try again");
        return;
      }


      Customer customer = Customer(firstName, lastName, email, phoneNumber, password);
      customers.add(customer);

      print("REGISTRATION SUCCESSFULL");
      print("wellcome $firstName to our coffee shop!");

    }
    
    void menuLogin(){
      while(true){
      print("=====LOGIN=====");
      stdout.write("EMAIL: ");
      String email = stdin.readLineSync()!;
      stdout.write("PASSWORD: ");
      String password = stdin.readLineSync()!;

      bool loginSuccess = false;
      Customer? loggedInCustomer;

      for(Customer customer in customers){
        if(customer.email == email && customer.password == password){
          loginSuccess = true;
          loggedInCustomer = customer;
          break;
        }
      }
      if(loginSuccess){
        print("Login Successfull\n");
        print("WELCOME TO COFFEE SHOP ${loggedInCustomer!.firstName}!\n");
        print("What kind of coffee do you like");
        print("=====Coffee Menu=====");
        print("[1] Espresso");
        print("[2] Latte");
        print("[3] Capuccino");
        print("[4] Amerikano");
        stdout.write("Choose your coffe: ");
        int coffeeChoice = int.parse(stdin.readLineSync()!);

        if(coffeeChoice == 1){
          print("HERE'S YOUR ESPRESSO! THANK YOU");
        }else if(coffeeChoice == 2){
          print("HERE YOUR LATTE! THANK YOU");
        }else if(coffeeChoice == 3){
          print("HERE'S YOUR Capuccino! THANK YOU");
        }else if(coffeeChoice == 4){
          print("HERE'S YOUR AMERIKANO! THANK YOU");
        }else{
          print("Invalid choice: please choose again;");
        }

        break;
      }else{
        print("Login Failed! Email or password does not match");
        print("please try again");
      }
    }
    }

  
