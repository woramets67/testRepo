class Car{
  String brand;
  int years;

  Car(this.brand,this.years);
  
  void showInfo(){
    print('$brand ,$years');
  }

}

void main(){
  Car myCar = Car('Toyota' , 2000);
  myCar.showInfo();
}