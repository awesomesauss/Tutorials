import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _largeShirt = TextEditingController();
  final TextEditingController _mediumShirt = TextEditingController();
  final TextEditingController _smallShirt = TextEditingController();


  String discountlabel = "(no discount)";
  bool spstudent = false;
  int largeQty = 0;
  int medQty = 0;
  int smaQty = 0;
  double largeSubtotal = 0.0;
  double medSubtotal = 0.0;
  double smaSubtotal = 0.0;
  double totalPrice = 0.0;

  void checked(bool? value) {}

  void calculatetotal() {
    int lQty = int.tryParse(_largeShirt.text) ?? 0;
    int mQty = int.tryParse(_mediumShirt.text) ?? 0;
    int sQty = int.tryParse(_smallShirt.text) ?? 0;

    double lSub = lQty * 15.0;
    double mSub = mQty * 12.0;
    double sSub = sQty * 10.0;

    double subtotal = lSub + mSub + sSub;
    String label = "(no discount)";

    if (_largeShirt.text.isEmpty || _mediumShirt.text.isEmpty || _smallShirt.text.isEmpty){
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter values for all fields!"),
          duration: Duration(seconds: 2))
      );
    }


    if (spstudent) {
      subtotal = subtotal * 0.9;
      label = "(10% discount)";
    }
    setState(() {
      largeQty = lQty;
      medQty = mQty;
      smaQty = sQty;
      largeSubtotal = lSub;
      medSubtotal = mSub;
      smaSubtotal = sSub;
      totalPrice = subtotal;
      discountlabel = label;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurpleAccent,
        title: Text(
          "SP T-Shirt",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Column(
            children: [
              const SizedBox(height: 20),
              Image.asset("assets/images/T.png"),

              const SizedBox(height: 20),
              TextField(
                keyboardType: TextInputType.number,
                inputFormatters: <TextInputFormatter>[
                  FilteringTextInputFormatter.digitsOnly,
                ],
                controller: _largeShirt,
                decoration: const InputDecoration(
                  labelText: 'Large Shirts',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                keyboardType: TextInputType.number,
                inputFormatters: <TextInputFormatter>[
                  FilteringTextInputFormatter.digitsOnly,
                ],
                controller: _mediumShirt,
                decoration: const InputDecoration(
                  labelText: 'Medium Shirts',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                keyboardType: TextInputType.number,
                inputFormatters: <TextInputFormatter>[
                  FilteringTextInputFormatter.digitsOnly,
                ],
                controller: _smallShirt,
                decoration: const InputDecoration(
                  labelText: 'Small Shirts',
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),
              Column(
                children: [
                  SizedBox(
                    width: 220,
                    child: CheckboxListTile(
                      controlAffinity: ListTileControlAffinity.platform,
                      title: const Text(
                        "SP Student?",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      value: spstudent,
                      onChanged: (value) {
                        setState(() {
                          spstudent = value as bool;
                        });
                      },
                    ),
                  ),

                  FilledButton(
                    onPressed: calculatetotal,
                    child: const Text("Check Total"),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    "Total: $discountlabel \$${totalPrice.toStringAsFixed(2)}",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      border: Border.all(
                        color: Colors.black,
                        width:1
                      )),
                    child: Column(
                      children: [
                        const Text(
                          "Large",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text("Qty: $largeQty"),
                        Text("\$${largeSubtotal.toStringAsFixed(2)}"),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(color: const Color.fromARGB(255, 255, 255, 255),
                    border: Border.all(
                        color: Colors.black,
                        width:1 
                      )),
                    child: Column(
                      children: [
                        const Text(
                          "Medium",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text("Qty: $medQty"),
                        Text("\$${medSubtotal.toStringAsFixed(2)}"),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(color: const Color.fromARGB(255, 229, 159, 154),
                    border: Border.all(
                        color: Colors.black,
                        width:1
                      )),
                    child: Column(
                      children: [
                        const Text(
                          "Small",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text("Qty: $smaQty"),
                        Text("\$${smaSubtotal.toStringAsFixed(2)}"),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
