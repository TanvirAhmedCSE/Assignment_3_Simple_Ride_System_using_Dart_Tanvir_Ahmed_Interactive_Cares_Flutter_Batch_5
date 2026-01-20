void main(){
  Driver driver = Driver("Karim Ali", 24, "Bike");
  print(driver.getInfo());   // Print driver info

  Ride ride = BikeRide();

  printFare(ride, 45);  // Print total fare for 45 km ride
}

class Person{
  String _name;    // Private variable
  int _age;       // Private variable

  Person(this._name,this._age);

  String get name => _name;   // Public getter
  int get age => _age;       // Public getter

  // Method to override
  String getInfo(){        
    return "Name: $name, Age: $age";
  }
}

// Inheritance
class Driver extends Person{
  String vehicle;    // Extra variable

  Driver(String name,int age,this.vehicle): super(name,age);

  // Method Overriding: Override the method getInfo() to print name, age and vehicle type
  @override
  String getInfo(){   
    return "Name: $name, Age: $age, Vehicle: $vehicle";   
  }
}

// Abstraction
abstract class Ride{    
  double calculateFare(double distance);
}

// Implementation
class BikeRide implements Ride{
  @override
  double calculateFare(double distance){
    return distance * 30;   // Assume, fare logic = 30 Tk per km
  }
}

// Polymorphism
void printFare(Ride ride, double distance){
  double fare = ride.calculateFare(distance);
  print("Total ride fare: $fare tk for $distance km (30 tk/km)");
}