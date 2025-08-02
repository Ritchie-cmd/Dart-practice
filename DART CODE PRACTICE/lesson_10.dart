void main(){   // USING BREAK KEY WORD

for(int i = 1; i <= 10; i++){
  print(i);
  if( i == 5){   // THIS CODE WILL OUTPUT 1 TO 10 BUT SINCE WE USE BREAK 1 == 5 THE OUTPUT WILL STOP IN 5 
    break;
  }
}

// USING CONTINUE KEYWORD
for(int i = 1; i <= 10; i++){
  if( i == 5){    // THIS CODE OUTPUT IS 1 TO 10 BUT SINCE WE USE CONTINUE I == 5, THE COUNTING WILL STILL CONTINUE 
    continue;     // INTO 10 BUT THE 5 WILL DISAPPEAR
  }
  print(i);
}

}