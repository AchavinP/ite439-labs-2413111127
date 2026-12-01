class Product {
  final String id;
  final String name;
  final double price;
  final int stock;

  Product({
    required this.id,
    required this.name,
    required this.price,
    this.stock = 0,
  });

  String shippingLabel(){
    return price >=1000 ? 'ส่งฟรี': 'ค่าส่ง 50 บาท';
  }

  @override
  /*String toString() {
    // TODO: implement toString
    return 'Product($id) $name ${price.toStringAsFixed(2)} บาท';
  }*/
  String toString() => 'Product($id) $name ${price.toStringAsFixed(2)} บาท';
  //getter method
  bool get isInstock => stock > 0;
  String get priceWaitVat => (price *1.07).toStringAsFixed(2);


}//end of class Product
   class Book extends Product{
    final String author;
    Book({
      required super.id,
      required super.name,
      required super.price,

      super.stock,
      required this.author,
    });

    @override
  String toString() => 'ส่งฟรีทุกกรณี';
    
}//end of clasbook

void main(){
  final mouse = Product(id: 'p1', name: 'Lenovo', price: 590);
  final laptop = Product(id: 'p2', name: 'Asus', price: 32900,stock: 5);


  print(mouse.name);
  print(laptop.price);
  print(mouse.stock);

  print(mouse);
  print(laptop.shippingLabel());

  print(mouse.isInstock);
  print(laptop.priceWaitVat);

  final book = Book(
    id: 'b1', 
    name: 'Harry Porter', 
    price: 450, 
    stock: 3,
    author: 'JK Rolling'
    );

  print(book.isInstock);
    final cart = <Product>[mouse, laptop, book];
    for(final item in cart){
      print('${item.name} -> ${item.shippingLabel()}');

    }
}

