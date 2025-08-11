import 'package:flutter/material.dart';

class Product {
  final String title;
  final String description;
  final String image;
  final double price;
  final List<Color> colors;
  final String category;
  final double rate;

  Product({
    required this.title,
    required this.description,
    required this.image,
    required this.price,
    required this.colors,
    required this.category,
    required this.rate,
  });
}

final List<Product> products = [
      Product(
      title: "nn spray",
    description:
        "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Donec massa sapien faucibus et molestie ac feugiat. In massa tempor nec feugiat nisl. Libero id faucibus nisl tincidunt.",
    image: "assets/14.png",
    price: 60,
    
    category: "nn cosmatics",
    rate: 4.8, colors: [
      const Color.fromARGB(141, 40, 255, 255),
    ],
  ),
    Product(
    title: " nn spray",
    description:
        "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Donec massa sapien faucibus et molestie ac feugiat. In massa tempor nec feugiat nisl. Libero id faucibus nisl tincidunt.",
    image: "assets/17.png",
    price: 60,
    
    category: "nn cosmatics",
    rate: 4.8, colors: [
      const Color.fromARGB(255, 25, 183, 231),
    ],
  ),
    Product(
    title: " nn spray",
    description:
        "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Donec massa sapien faucibus et molestie ac feugiat. In massa tempor nec feugiat nisl. Libero id faucibus nisl tincidunt.",
    image: "assets/18.png",
    price: 60,
    
    category: "nn cosmatics",
    rate: 4.8, colors: [
      const Color.fromARGB(255, 51, 255, 0),
    ],
  ), 
  Product(
    title: "spary shales",
    description:
        "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Donec massa sapien faucibus et molestie ac feugiat. In massa tempor nec feugiat nisl. Libero id faucibus nisl tincidunt.",
    image: "assets/2.png",
    price: 60,
    colors: [
      const Color.fromARGB(255, 0, 0, 0),
      const Color.fromARGB(255, 255, 17, 0),
      const Color.fromARGB(255, 43, 19, 255),
    ],
    category: "Spary",
    rate: 4.8,
  ),
  Product(
    title: "Deep Fresh",
    description:
        "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Donec massa sapien faucibus et molestie ac feugiat. In massa tempor nec feugiat nisl. Libero id faucibus nisl tincidunt.",
    image: "assets/3.png",
    price: 55,
    colors: [
      const Color.fromARGB(255, 65, 214, 7),
      const Color.fromARGB(255, 243, 21, 169),
      const Color.fromARGB(255, 255, 17, 0),
      const Color.fromARGB(255, 43, 19, 255),
    ],
    category: "HandWash",
    rate: 4.8,
  ),
  Product(
    title: "Hand Wash",
    description:
        "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Donec massa sapien faucibus et molestie ac feugiat. In massa tempor nec feugiat nisl. Libero id faucibus nisl tincidunt.",
    image: "assets/4.png",
    price: 30,
    colors: [
      const Color.fromARGB(255, 65, 214, 7),
      const Color.fromARGB(255, 243, 21, 169),
      const Color.fromARGB(255, 255, 17, 0),
      const Color.fromARGB(255, 43, 19, 255),
    ],
    category: "HandWash",
    rate: 4.8,
  ),
  Product(
    title: "Feminine Pads",
    description:
        "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Donec massa sapien faucibus et molestie ac feugiat. In massa tempor nec feugiat nisl. Libero id faucibus nisl tincidunt.",
    image: "assets/5.png",
    price: 30,
    colors: [
      Colors.black,
      Colors.pink,
      const Color.fromARGB(255, 55, 0, 255)
    ],
    category: "Peds",
    rate: 4.8,
  ),
  Product(
    title: " Cotton Ears",
    description:
        "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Donec massa sapien faucibus et molestie ac feugiat. In massa tempor nec feugiat nisl. Libero id faucibus nisl tincidunt.",
    image: "assets/6.png",
    price: 25,
    
    category: "cotton",
    rate: 4.8, colors: [
      const Color.fromARGB(255, 25, 183, 231),
    ],
  ),
    Product(
    title: "nn spray",
    description:
        "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Donec massa sapien faucibus et molestie ac feugiat. In massa tempor nec feugiat nisl. Libero id faucibus nisl tincidunt.",
    image: "assets/12.png",
    price: 60,
    
    category: "nn cosmatics",
    rate: 4.8, colors: [
      const Color.fromARGB(255, 0, 0, 0),
    ],
  ),
    Product(
      title: "nn spray",
    description:
        "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Donec massa sapien faucibus et molestie ac feugiat. In massa tempor nec feugiat nisl. Libero id faucibus nisl tincidunt.",
    image: "assets/14.png",
    price: 60,
    
    category: "nn cosmatics",
    rate: 4.8, colors: [
      const Color.fromARGB(141, 40, 255, 255),
    ],
  ),
    Product(
    title: " nn spray",
    description:
        "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Donec massa sapien faucibus et molestie ac feugiat. In massa tempor nec feugiat nisl. Libero id faucibus nisl tincidunt.",
    image: "assets/17.png",
    price: 60,
    
    category: "nn cosmatics",
    rate: 4.8, colors: [
      const Color.fromARGB(255, 25, 183, 231),
    ],
  ),
    Product(
    title: " nn spray",
    description:
        "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Donec massa sapien faucibus et molestie ac feugiat. In massa tempor nec feugiat nisl. Libero id faucibus nisl tincidunt.",
    image: "assets/18.png",
    price: 60,
    
    category: "nn cosmatics",
    rate: 4.8, colors: [
      const Color.fromARGB(255, 51, 255, 0),
    ],
  ),
  Product(
    title: "Adela",
    description:
        "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Donec massa sapien faucibus et molestie ac feugiat. In massa tempor nec feugiat nisl. Libero id faucibus nisl tincidunt.",
    image: "assets/1.png",
    price: 50,
    colors: [
      Colors.black,
    ],
    category: "cosmatics",
    rate: 4.8,
  ),
   Product(
    title: " nn spray",
    description:
        "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Donec massa sapien faucibus et molestie ac feugiat. In massa tempor nec feugiat nisl. Libero id faucibus nisl tincidunt.",
    image: "assets/15.png",
    price: 60,
    
    category: "nn cosmatics",
    rate: 4.8, colors: [
      const Color.fromARGB(255, 0, 0, 0),
    ],
  ),
];
