class ProductModel{
  late int id;
  late String image;
  late String name;
  late String detail;
  late int price;
  late int quantity;



  ProductModel({required this.image, required this.name, required this.detail, required this.price,required this.quantity});

   ProductModel.fromJson(dynamic e){
     id=e['product_id'];
     image=e['product_image'];
     name=e['product_name'];
     detail=e['product_detail'];
     price=e['product_price'];
     quantity=e['product_quantity'];
   }


}

List<ProductModel>cartItems = [];
num get totalPrice=>cartItems.fold(0, (total,current)=>total+current.price*current.quantity);

List<ProductModel>toJson() =>cartItems;
