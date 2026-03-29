import 'package:flutter/material.dart';

class CountScreen extends StatefulWidget {
  //iniciar y finalizar procesos bueno para animaciones
  const CountScreen({super.key});

  @override
  State<CountScreen> createState() => _CountScreenState();
}

class _CountScreenState extends State<CountScreen> {
  int countClicks = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Mi App")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$countClicks',
              style: const TextStyle(
                fontSize: 80,
                fontFamily: 'Verdana',
                fontWeight: FontWeight.w100,
              ),
            ),
            const Text(
              "Cantidad de Clicks",
              style: TextStyle(
                fontSize: 20,
                fontFamily: 'Verdana',
                fontWeight: FontWeight.w100,
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          countClicks = countClicks + 1;
          setState(() {
          });
        },
        child: const Icon(Icons.plus_one),
      ),
    );
  }
}
