import 'dart:io';
 void main(){

  while(true){
    stdout.write("AGE: ");
    int age = int.parse(stdin.readLineSync()!);

    if(age > 18){
      print("Legal");
      exit(0);
    }else{
      print("minor, comeback later");
    }
  }
 }