import 'dart:io';

class Model{
  int ? id;
  String ? event;
  double ? price;
  int ? quantity;
  Model(this.id,this.event,this.price,this.quantity);
}

class Booking{
  List<Model>bookings = [
    Model(1, 'dancing', 800, 26),
    Model(2, 'Singing', 700, 60),
    Model(3, 'Movie', 500, 80)
  ];
  List<Model> cart =[];
  double ? total = 0.0;
  void showticket(){
    print('Showing ticket');
    for(var tickets in bookings){
      print('${tickets.id}--${tickets.event}--${tickets.price}--${tickets.quantity}');
    }
  }
  void bookticket(){
    print("Booking ticket");
    int ? id = int.tryParse(stdin.readLineSync()!);
    Model ? selected = bookings.firstWhere((b)=>b.id == id , orElse: ()=> Model(0, '', 0,0));
    if(selected.id == 0){
      print("Invalid id");
    }
    print("How many tickets you want ");
    int ?tickets = int.tryParse(stdin.readLineSync()!);
    if(tickets == null  ||  tickets <=0){
      print("No tickets invalid number ");
    }
    if(tickets! > selected.quantity!){
      print("Insufficient tickets");
    }
    cart.add(Model(selected.id, selected.event, selected.price, tickets));
    selected.quantity = selected.quantity! - tickets;
    total = selected.price! * tickets;
    print("Total amount is : $total");
    print("Remaing seats :  ${selected.quantity}");
  }
  
  void displayticket(){
    print("Showing tickets ");
    if(cart.isEmpty){
      print("No ticket booked");
    }
    else{
      for (var item in cart) {
        print("${item.event} - ${item.quantity} tickets - ₹${item.price! * item.quantity!}");
      }
      print("Total amount is : $total");
    }
  }
  void checkout(){
    print("Checking out..");
    displayticket();
    print("Thanking you bye..");
    cart.clear();
  }
  void start(){
    while(true){
      print("1) Showticket 2) Bookticket 3)Displayticket 4)Checkout");
      int ? choice = int.tryParse(stdin.readLineSync()!);
      switch(choice){
        case 1:
          showticket();
          break;
        case 2 :
          bookticket();
          break;
        case 3 :
          displayticket();
          break;
        case 4:
          checkout();
          break;
      }
    }
  }
}

void main(){
  Booking book = Booking();
  book.start();
}

