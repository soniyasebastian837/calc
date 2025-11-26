import 'package:flutter/material.dart';

class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  TextEditingController Heightcontroller = TextEditingController();
  TextEditingController Weightcontroller = TextEditingController();
  String result = "";
  void CalculateBMI() {
    double height = double.parse(Heightcontroller.text) / 100;
    double weight = double.parse(Weightcontroller.text);
    double BMI = weight / (height * height);
    if (BMI >= 40) {
      setState(() {
        result = "Your BMI is ${BMI.toStringAsFixed(2)} Overweight";
      });
    }
  else if(BMI<18){
    setState(() {
      result = "Your BMI is ${BMI.toStringAsFixed(2)} Underweight";
    });
  }
  else{setState(() {
   result = "Your BMI is ${BMI.toStringAsFixed(2)} Normalweight"; 
  });}
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.yellow, Colors.orange],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            SizedBox(height: 20),
            Text(
              "BMI Calculator",
              style: TextStyle(
                color: Colors.white,
                fontSize: 36,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 25),
            SizedBox(
              height: 250,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 15,right: 15),
                    child: Column(
                      children: [
                        SizedBox(height: 20),
                        TextField(
                          controller: Heightcontroller,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: const Color.fromARGB(255, 240, 229, 229),
                            labelText: "Height(cm)",
                            prefixIcon: Icon(Icons.height),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.white12),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.white),
                            ),
                          ),
                        ),
                        SizedBox(height: 10),
                        TextField(
                          controller: Weightcontroller,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: const Color.fromARGB(255, 240, 229, 229),
                            labelText: "Weight(kg)",
                            prefixIcon: Icon(Icons.monitor_weight),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.white12),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.white),
                            ),
                          ),
                        ),
                        SizedBox(height: 15),
                        GestureDetector(
                          onTap: () {
                            CalculateBMI();
                          },
                          child: Container(
                            height: 30,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(6),
                              gradient: LinearGradient(
                                colors: [Colors.yellow, Colors.orange],
                              ),
                            ),
                            child: Center(
                              child: Text(
                                "Calculator",
                                style: TextStyle(
                                  color: const Color.fromARGB(255, 2, 59, 105),
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 15,),
                        Text("$result"),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
