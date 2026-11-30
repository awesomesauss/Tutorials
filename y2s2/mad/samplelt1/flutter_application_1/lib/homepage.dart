import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _firstdigit = TextEditingController();
  final TextEditingController _seconddigit = TextEditingController();

  final List<String> numberwords = [
    "blank",
    "zero",
    "one",
    "two",
    "three",
    "four",
    "five",
    "six",
    "seven",
    "eight",
    "nine",
  ];

  String first = "zero";
  String second = "zero";
  int subtotal = 0;

  void add() {
    int firstdigit = int.tryParse(_firstdigit.text) ?? 0;
    int seconddigit = int.tryParse(_seconddigit.text) ?? 0;

    setState(() {
      subtotal = firstdigit + seconddigit;

      int tensdigit = subtotal ~/ 10;
      int onesdigit = subtotal % 10;

      first = tensdigit==0 ? "blank" : numberwords[tensdigit+1];
      second = onesdigit==0? "blank" : numberwords[onesdigit+1];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "7 - Segment Display",
          style: TextStyle(color: Colors.purple),
        ),
        backgroundColor: Colors.grey,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              keyboardType: TextInputType.number,
              inputFormatters: <TextInputFormatter>[
                FilteringTextInputFormatter.digitsOnly,
              ],
              controller: _firstdigit,
              decoration: const InputDecoration(
                labelText: '1st digit',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            TextField(
              keyboardType: TextInputType.number,
              inputFormatters: <TextInputFormatter>[
                FilteringTextInputFormatter.digitsOnly,
              ],
              controller: _seconddigit,
              decoration: const InputDecoration(
                labelText: '2nd digit',
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 10),
            FilledButton(onPressed: add, child: Text("Add")),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/image/$first.png', width: 100),
                Image.asset('assets/image/$second.png', width: 100),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
