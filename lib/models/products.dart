import 'package:flutter/material.dart';

List<String> groceryCategories = ['ALL', 'Fruit', 'Vegetable', 'Milk', 'Egg'];

class Grocery {
  final String description, name, image, category;
  final double rate, price;
  final Color color;
  final bool isRecent;

  Grocery({
    required this.category,
    required this.image,
    required this.description,
    required this.name,
    required this.rate,
    required this.color,
    required this.price,
    required this.isRecent,
  });
}

List<Grocery> groceryItems = [
  Grocery(
    category: 'Fruit',
    image: 'assets/images/orange.png',
    name: 'Orange',
    isRecent: false,
    price: 9.99,
    rate: 4.5,
    color: Colors.orange,
    description: description,
  ),
  Grocery(
    image: 'assets/images/broccoli.png',
    category: 'Vegetable',
    name: 'Broccoli',
    description: description,
    price: 10.9,
    rate: 4.0,
    isRecent: false,
    color: Colors.green,
  ),
  Grocery(
    category: 'Fruit',
    name: 'Apple',
    image: 'assets/images/apple.png',
    price: 15.15,
    rate: 4.5,
    color: Colors.red,
    isRecent: false,
    description: description,
  ),
  Grocery(
    category: 'Vegetable',
    image: 'assets/images/potato.png',
    description: description,
    name: 'Potato',
    isRecent: false,
    rate: 3.5,
    color: Colors.brown,
    price: 9.9,
  ),
  Grocery(
    category: 'Vegetable',
    image: 'assets/images/lettuce.png',
    color: Colors.lightGreenAccent,
    name: 'Celery',
    isRecent: true,
    description: description,
    rate: 5.0,
    price: 11.0,
  ),
  Grocery(
    category: 'Vegetable',
    image: 'assets/images/carrot.png',
    name: 'Carrot',
    isRecent: true,
    description: description,
    price: 23.5,
    color: Colors.orange,
    rate: 3.5,
  ),
  Grocery(
    image: 'assets/images/grape.png',
    name: 'Grape Fruit',
    category: 'Fruit',
    isRecent: false,
    color: Colors.redAccent,
    price: 20.7,
    rate: 4.0,
    description: description,
  ),
  Grocery(
    image: 'assets/images/mango.png',
    name: 'Mango',
    category: 'Fruit ',
    color: Colors.redAccent,
    isRecent: false,
    price: 16.0,
    rate: 4.5,
    description: description,
  ),
  Grocery(
    category: 'Fruit',
    image: 'assets/images/melon.png',
    isRecent: false,
    description: description,
    name: 'Melon',
    color: Colors.orangeAccent,
    rate: 3.9,
    price: 11.11,
  ),
  Grocery(
    category: 'Milk',
    image: 'assets/images/milk.png',
    isRecent: false,
    description: description,
    name: 'Milk',
    color: Colors.grey.shade600,
    rate: 4.0,
    price: 20.0,
  ),
  Grocery(
    category: 'Egg',
    image: 'assets/images/egg.png',
    isRecent: false,
    description: description,
    name: 'Egg',
    color: Colors.orange.shade800,
    rate: 5.0,
    price: 15.5,
  ),
];
const description =
    "are an essential part of a healthy diet, providing the body with a wide range of nutrients, vitamins, and minerals that are crucial for overall well-being. Apples, for example, are not only rich in dietary fiber, which aids digestion and promotes gut health, but they also contain antioxidants that help reduce the risk of chronic diseases. Regular consumption of apples can improve heart health, lower cholesterol levels, and contribute to better weight management";
