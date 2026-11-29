import 'package:flutter/material.dart';
import 'package:untitled37/calculate.dart';
import 'package:untitled37/recalculate.dart';

void main(){
  runApp(BMI());
}
class BMI extends StatefulWidget{
  const BMI({super.key});

  State<BMI> createState() => _BMIState();
}
class _BMIState extends State<BMI>{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: calculate(),
      ),
    );
  }

}
