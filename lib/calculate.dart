import 'package:flutter/material.dart';
import 'package:untitled37/recalculate.dart';

class calculate extends StatefulWidget {
  const calculate({super.key});

  State<calculate> createState() => _calculateState();
}

class _calculateState extends State<calculate> {
  bool isMale = true;
  final Color activeColor = const Color(0xFF333245);
  final Color xColor = const Color(0xFF1d2036);
  final Color inactiveColor = const Color(0xFF111328);
  final Color yColor = const Color(0xFF5d606f);
  double value = 150.0;
  int weight = 60;
  int age = 25;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "BMI CALCULATOR",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: inactiveColor,
      ),
      backgroundColor: inactiveColor,
      body: Container(
        padding: EdgeInsets.all(15),
        child: ListView(
          children: [
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        isMale = true;
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: !isMale ? xColor : activeColor,
                      minimumSize: Size(double.infinity, 200),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: 0,
                    ),
                    child: Column(
                      children: [
                        Icon(Icons.male, color: Colors.white, size: 80),
                        SizedBox(height: 20),
                        Text("MALE", style: TextStyle(color: Colors.white)),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 25),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        isMale = false;
                      });
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: isMale ? xColor : activeColor,
                      minimumSize: Size(double.infinity, 200),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: 0,
                    ),
                    child: Column(
                      children: [
                        Icon(Icons.female, color: Colors.white, size: 80),
                        SizedBox(height: 20),
                        Text(
                          "FEMALE",
                          style: TextStyle(color: Colors.white, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 200,
              child: Container(
                color: xColor,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "HEIGHT",
                      style: TextStyle(color: Colors.white38, fontSize: 15),
                    ),
                    Text(
                      "$value cm",
                      style: TextStyle(color: Colors.white, fontSize: 25),
                    ),
                    Slider(
                      thumbColor: Color(0xFFEB1555),
                      activeColor: Color(0xFFEB1555),
                      min: 100,
                      max: 200,
                      value: value,
                      onChanged: (val) {
                        setState(() {
                          value = val.round().toDouble();
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    width: double.infinity,
                    height: 250,
                    child: Container(
                      color: xColor,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "weight",
                            style: TextStyle(
                              color: Colors.white38,
                              fontSize: 20,
                            ),
                          ),
                          Text(
                            "$weight",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 35,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              ElevatedButton(
                                onPressed: () {
                                  setState(() {
                                    weight--;
                                  });
                                },
                                child: Icon(Icons.remove, color: Colors.white),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: yColor,
                                  shape: CircleBorder(),
                                  fixedSize: Size(50, 50),
                                ),
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  setState(() {
                                    weight++;
                                  });
                                },
                                child: Icon(Icons.add, color: Colors.white),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: yColor,
                                  shape: CircleBorder(),
                                  fixedSize: Size(50, 50),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 20),
                Expanded(
                  child: SizedBox(
                    width: double.infinity,
                    height: 250,
                    child: Container(
                      color: xColor,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "age",
                            style: TextStyle(
                              color: Colors.white38,
                              fontSize: 20,
                            ),
                          ),
                          Text(
                            "$age",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 35,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              ElevatedButton(
                                onPressed: () {
                                  setState(() {
                                    age--;
                                  });
                                },
                                child: Icon(Icons.remove, color: Colors.white),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: yColor,
                                  shape: CircleBorder(),
                                  fixedSize: Size(50, 50),
                                ),
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  setState(() {
                                    age++;
                                  });
                                },
                                child: Icon(Icons.add, color: Colors.white),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: yColor,
                                  shape: CircleBorder(),
                                  fixedSize: Size(50, 50),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            // SizedBox(height: 20,),
          ],
        ),
      ),
      bottomNavigationBar: SizedBox(
        height: 70,
        child: ElevatedButton(
          onPressed: () {
            double heightInMeters = value / 100;
            double bmi = weight / (heightInMeters * heightInMeters);
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => result(bmiResult: bmi)),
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
            'CALCULATE',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
