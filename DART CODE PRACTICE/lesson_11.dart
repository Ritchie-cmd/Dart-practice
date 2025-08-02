// EXPLORING FUNTION OR METHODS
//DEFINE A Function
//PASS PARAMETER TO FUNCTION
//RETURN VALUE FROM FUNCTION

//                                               void main(){    
//              
//                                                 FindParameter();                                 

//                                                }

//                                               void FindParameter(){

//                                               int length = 4;
//                                               int breadth = 2;

//                                               int perimeter = 2 * (length + breadth);

//                                               print("the perimeter is $perimeter");
//                                                }



  void main(){                  

 FindParameter(4,2);  

 getArea(10, 5);                               

  }

 void FindParameter(int length, int breadth){


 int perimeter = 2 * (length + breadth);

  print("the perimeter is $perimeter");
}

//  NOW WE USE THE RETURN VALUE FROM ITS FUNCTION

int getArea(int length, int breadth){

  int area = length * breadth;

  print("the area is $area");

  return area;                      // SINCE WE USE INT NOT VOID WE ALSO NEED RETURN;

}
