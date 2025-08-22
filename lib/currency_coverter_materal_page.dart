import 'package:flutter/material.dart';

class CurrencyConverterPage extends StatefulWidget {
  CurrencyConverterPage({super.key}) {
    print('constructor');
  }

  @override
  State<CurrencyConverterPage> createState() => _CurrencyConverterPageState();
}

class _CurrencyConverterPageState extends State<CurrencyConverterPage> {
  late double result;
  final TextEditingController textEditingController = TextEditingController();

  @override
  void initState() {
    super.initState();
    result = 0;
    print('initState called');
  }

  @override
  Widget build(BuildContext context) {
    print('build called');

    final border = OutlineInputBorder(
      borderSide: const BorderSide(
        color: Colors.black,
        width: 2,
        style: BorderStyle.solid,
      ),
      borderRadius: const BorderRadius.all(Radius.circular(12)),
    );

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF2D7ABA), Color(0xFF1B3B73)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            elevation: 12,
            margin: const EdgeInsets.symmetric(horizontal: 20),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Column(
                        children: [
                          Image.network(
                            'https://tse2.mm.bing.net/th/id/OIP.iMnXKOix_JvmgbMnjr7tbAHaFO?pid=Api&P=0&h=180',
                            width: 100,
                            height: 60,
                          ),
                          const SizedBox(height: 29),
                          const Text(
                            "USD",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 20),
                      Text(
                        "To",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      Column(
                        children: [
                          Image.network(
                            'https://tse4.mm.bing.net/th/id/OIP.qvjOg9QWBliDQX_jf4t6KAHaF7?pid=Api&P=0&h=180',
                            width: 100,
                            height: 90,
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            "NPR",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),

                  const SizedBox(height: 15),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 400),
                    child: Text(
                      result.toStringAsFixed(2),
                      key: ValueKey<double>(result),
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.blueAccent,
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  TextField(
                    controller: textEditingController,
                    style: const TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      hintText: 'Enter amount in USD',
                      hintStyle: const TextStyle(color: Colors.grey),
                      prefixIcon: const Icon(Icons.monetization_on),
                      filled: true,
                      fillColor: Colors.white,
                      focusedBorder: border,
                      enabledBorder: border,
                    ),
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        result =
                            double.parse(textEditingController.text) * 139.9;
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      elevation: 6,
                      backgroundColor: Colors.blueAccent,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Convert',
                      style: TextStyle(fontSize: 18),
                    ),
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
