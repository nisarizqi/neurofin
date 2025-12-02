import 'package:flutter/cupertino.dart';
import 'package:font_awesome_icon_class/font_awesome_icon_class.dart';

IconData getTypeIcon(String type) {
  switch (type) {
    case 'Grocery':
      return CupertinoIcons.cart_fill;

    case 'Transport':
      return CupertinoIcons.car_fill;

    case 'Income':
      return CupertinoIcons.money_dollar_circle_fill;

    case 'Bills':
      return CupertinoIcons.doc_text_fill;

    case 'Gift':
      return CupertinoIcons.gift_fill;

    case 'Food':
      return FontAwesomeIcons.bowlFood;

    case 'Drinks':
      return FontAwesomeIcons.glassWater;

    case 'Shopping':
      return FontAwesomeIcons.shoppingBag;

    case 'Entertainment':
      return FontAwesomeIcons.film;

    case 'Savings':
      return FontAwesomeIcons.piggyBank;

    default:
      return CupertinoIcons.question_circle_fill;
  }
}
