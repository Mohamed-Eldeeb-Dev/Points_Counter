import 'package:flutter/material.dart';

void main() {
  runApp(const PointsCounter());
}

class PointsCounter extends StatefulWidget {
  const PointsCounter({super.key});

  @override
  State<PointsCounter> createState() => _PointsCounterState();
}

class _PointsCounterState extends State<PointsCounter> {
  int TeamA = 0;

  int TeamB = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(255, 249, 155, 60),
          title: const Text(
            "Pointer counter",
            style: TextStyle(
                fontSize: 23, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          leading:
              IconButton(onPressed: () {}, icon: const Icon(Icons.arrow_back)),
          actions: [
            IconButton(onPressed: () {}, icon: const Icon(Icons.person_2))
          ],
        ),
        body: SingleChildScrollView(
          child: SafeArea(
              child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      const Text(
                        "Team A",
                        style: TextStyle(
                            fontSize: 30, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        "$TeamA",
                        style: const TextStyle(
                            fontSize: 120, fontWeight: FontWeight.bold),
                      ),
                      ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                          ),
                          onPressed: () {
                            setState(() {
                              TeamA++;
                            });
                          },
                          child: const Text("Add 1 point ")),
                      ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                          ),
                          onPressed: () {
                            setState(() {
                              TeamA += 2;
                            });
                          },
                          child: const Text("Add 2 point ")),
                      ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                          ),
                          onPressed: () {
                            setState(() {
                              TeamA += 3;
                            });
                          },
                          child: const Text("Add 3 point "))
                    ],
                  ),
                  const SizedBox(
                    height: 450,
                    child: VerticalDivider(
                      width: 3,
                    ),
                  ),
                  Column(
                    children: [
                      const Text(
                        "Team B",
                        style: TextStyle(
                            fontSize: 30, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        "$TeamB",
                        style: const TextStyle(
                            fontSize: 120, fontWeight: FontWeight.bold),
                      ),
                      ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                          ),
                          onPressed: () {
                            setState(() {
                              TeamB++;
                            });
                          },
                          child: const Text("Add 1 point ")),
                      ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                          ),
                          onPressed: () {
                            setState(() {
                              TeamB += 2;
                            });
                          },
                          child: const Text("Add 2 point ")),
                      ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                          ),
                          onPressed: () {
                            setState(() {
                              TeamB += 3;
                            });
                          },
                          child: const Text("Add 3 point "))
                    ],
                  ),
                ],
              ),
              const SizedBox(
                height: 90,
              ),
              ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                  ),
                  onPressed: () {
                    setState(() {
                      TeamB = 0;
                      TeamA = 0;
                    });
                  },
                  child: const Text("Reset"))
            ],
          )),
        ),
      ),
    );
  }
}
