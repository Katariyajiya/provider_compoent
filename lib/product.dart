import 'dart:ui';

import 'package:flutter/material.dart';

class Product{
  final int id;
  final String name;
  final double price;
  final Color color;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.color,
  });
 }

 final List<Product> PRODUCTS = [
   Product(id: 0, name: 'laptop', price: 6547, color: Colors.black),
   Product(id: 1, name: 'smartphone', price: 4636, color: Colors.pink),
   Product(id: 2, name: 'phone', price: 3324, color: Colors.green),
 ];