import 'package:flutter/material.dart';
class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int count = 0;
  @override
  Widget build(BuildContext context) {
    Color counterColor = count > 10 ? Colors.red : Colors.green;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: Text("Counter App 01"),
        centerTitle: true,
      ),
      body: Center(
        child: Container(
          height: 250,
          width: 350,
          decoration: BoxDecoration(
            color: Colors.purple[50],
            borderRadius: BorderRadius.circular(15),

          ),

          child: SizedBox(
            child: Padding(
              padding: const EdgeInsets.all(12),

              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  // Counter Text
                  Text(
                    "$count",
                    style: TextStyle(
                      fontSize: 50,
                      fontWeight: FontWeight.bold,
                      color: counterColor,
                    ),
                  ),

                  SizedBox(height: 30),

                  // Buttons Row (+ and -)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [

                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            count--;
                          });
                        },
                        child: Text("-"),
                      ),

                      SizedBox(width: 20),

                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            count++;
                          });
                        },
                        child: Text("+"),
                      ),
                    ],
                  ),

                  SizedBox(height: 20),

                  // Reset Button
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        count = 0;
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey,
                    ),
                    child: Text("Reset"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
