void main(){

 // IF AND ELSE STATEMENTS

 var salary = 2000;

 if( salary > 20000){
  print("YOU GOT PROMOTION: ");
}else{
  print("YOU NEED TO WORK HARD: ");
}

//  IF ELSE IF LADDER STATEMENTS

   int marks = 700;

   if( marks >= 90 && marks < 100){
    print("A+ GRADE");
   }else if( marks >= 80 && marks < 90){
    print("A GRADE ");
   }else if(marks >= 70 && marks < 80){
    print("B GRADE");
   }else if(marks >= 60 && marks < 70){
    print("C GRADE");
   }else if(marks >= 59 && marks < 60){
    print("C GRADE");
   }else if(marks < 30){
    print("YOU FAILED");
   }else{
    print("INVALID INPUT PLEASE TRY AGAIN");
   }
}