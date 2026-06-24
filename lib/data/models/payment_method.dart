import 'package:flutter/material.dart';

class PaymentMethod {
  final String id;
  final String name;
  final String cardNumber;
  final String pic;
  final Color color;

  PaymentMethod({
    required this.id,
    required this.name,
    required this.cardNumber,
    required this.pic,
    required this.color,
  });
}

final List<PaymentMethod> paymentMethods = [
  PaymentMethod(
    id: 'visa',
    name: 'Visa',
    cardNumber: '80760 Oswaldo Cliffs',
    pic: "assets/svg/paymethod/visa.svg",
    color: const Color(0xFF1434CB),
  ),
  PaymentMethod(
    id: 'mastercard',
    name: 'Mastercard',
    cardNumber: '80760 Oswaldo Cliffs',
    pic: "assets/svg/paymethod/credit.svg",
    color: const Color(0xFFEB001B),
  ),
  PaymentMethod(
    id: 'paypal',
    name: 'PayPal',
    cardNumber: '80760 Oswaldo Cliffs',
    pic: "assets/svg/paymethod/paypal.svg",
    color: const Color(0xFF003087),
  ),
  PaymentMethod(
    id: 'apple',
    name: 'Apple Pay',
    cardNumber: '80760 Oswaldo Cliffs',
    pic: "assets/svg/paymethod/ApplePay.svg",
    color: Colors.black,
  ),
];
