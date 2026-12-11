import 'dart:ui';

class CardModel {
  final String image;
  final String title;
  final String number;
  final VoidCallback? ontap;
  CardModel({
    required this.image,
    required this.title,
    required this.number,
    this.ontap,
  });


  
}