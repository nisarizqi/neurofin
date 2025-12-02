import 'package:flutter/material.dart';

Color getTypeColor(String type) {
  switch (type) {
    case 'Grocery':
      return Colors.blue.shade500;

    case 'Transport':
      return Colors.orange.shade400;

    case 'Income':
      return Colors.green.shade400;

    case 'Bills':
      return Colors.red.shade400;

    case 'Gift':
      return Colors.purple.shade400;

    case 'Food':
      return Colors.brown.shade400;

    case 'Drinks':
      return Colors.teal.shade400;

    case 'Entertainment':
      return Colors.pink.shade400;

    case 'Savings':
      return Colors.amber.shade400;

    default:
      return Colors.indigoAccent.shade400;
  }
}
