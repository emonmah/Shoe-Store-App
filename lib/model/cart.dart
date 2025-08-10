import 'package:e_commerce/model/shoe.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Cart extends ChangeNotifier {
  List<Shoe> shoeShop = [
    Shoe(
      name: "White Formal Shoe",
      price: "3000",
      imgpath: "lib/shoes/3.jpg",
      description: "Nice Shoe",
    ),
    Shoe(
      name: "Black Formal Shoe",
      price: "2800",
      imgpath: "lib/shoes/2.jpg",
      description: "Nice Shoe",
    ),
    Shoe(
      name: "Black Round Shoe",
      price: "4500",
      imgpath: "lib/shoes/images.jpg",
      description: "Nice Shoe",
    ),
    Shoe(
      name: "Brown Formal Shoe",
      price: "5200",
      imgpath: "lib/shoes/Untitled.jpg",
      description: "Nice Shoe",
    ),
  ];

  List<Shoe> userCart = [];

  List<Shoe> getShoeList() {
    return shoeShop;
  }

  List<Shoe> getUserCart() {
    return userCart;
  }

  void addItemToCart(Shoe shoe) {
    userCart.add(shoe);
    notifyListeners();
  }

  void removeItemToCart(Shoe shoe) {
    userCart.remove(shoe);
    notifyListeners();
  }
}
