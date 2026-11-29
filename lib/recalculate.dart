import 'package:flutter/material.dart';
import 'package:untitled37/calculate.dart';


class result extends StatefulWidget{
  final double bmiResult;
  const result({super.key, required this.bmiResult});

  State<result> createState() => _resultState();
}
class _resultState extends State<result> {
  final Color inactiveColor = const Color(0xFF111328);
  final Color cardColor = const Color(0xFF1D1E33);

  String getResultText() {
    if (widget.bmiResult >= 25) {
      return 'OVERWEIGHT';
    } else if (widget.bmiResult > 18.5) {
      return 'NORMAL';
    } else {
      return 'UNDERWEIGHT';
    }
  }

  Color getResultColor() {
    if (widget.bmiResult >= 25) {
      return Colors.redAccent;
    } else if (widget.bmiResult > 18.5) {
      return const Color(0xFF24D876);
    } else {
      return Colors.amber;
    }
  }

  String getInterpretation() {
    if (widget.bmiResult >= 25) {
      return 'You have a higher than normal body weight. Try to exercise more.';
    } else if (widget.bmiResult > 18.5) {
      return 'You have a normal body weight. Good job!';
    } else {
      return 'You have a lower than normal body weight. You can eat a bit more.';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Your Result",
          style: TextStyle(
            color: Colors.white,
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: inactiveColor,
        automaticallyImplyLeading: false,
      ),
      backgroundColor: inactiveColor,
      body: Container(
        width: double.infinity,
        margin: const EdgeInsets.all(15),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              getResultText(),
              style: TextStyle(
                color: getResultColor(),
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              widget.bmiResult.toStringAsFixed(1),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 80,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              getInterpretation(),
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SizedBox(
        height: 70,
        child: ElevatedButton(
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const calculate()),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFEB1555),
            foregroundColor: Colors.white,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.zero,
            ),
          ),
          child: const Text(
            'RE-CALCULATE',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}