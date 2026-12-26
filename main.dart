import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// Main application
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tip Calculator',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const TipPage(),
    );
  }
}

// Tip Calculator Screen
class TipPage extends StatefulWidget {
  const TipPage({super.key});

  @override
  State<TipPage> createState() => _TipPageState();
}

class _TipPageState extends State<TipPage> {

  // Variables
  double bill = 0;
  double tipPercent = 10;
  int people = 1;

  // Calculations
  double get tip => bill * tipPercent / 100;

  double get total => bill + tip;

  double get perPerson => total / people;

  double get tipPerPerson => tip / people;

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        title: const Text(
          'Tip Calculator',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(

        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              // Heading
              const Text(
                'Calculate Your Bill',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              // Bill Input
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [

                      const Text(
                        'Bill Amount (₹)',
                        style: TextStyle(fontSize: 18),
                      ),

                      const SizedBox(height: 10),

                      TextField(
                        keyboardType:
                            const TextInputType.numberWithOptions(
                              decimal: true,
                            ),

                        decoration: const InputDecoration(
                          hintText: 'Enter bill amount',
                          border: OutlineInputBorder(),
                          prefixText: '₹ ',
                        ),

                        onChanged: (value) {
                          setState(() {
                            bill =
                                double.tryParse(value) ?? 0;
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Tip Slider
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [

                      Text(
                        'Tip Percentage: ${tipPercent.round()}%',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Slider(
                        value: tipPercent,
                        min: 0,
                        max: 30,
                        divisions: 30,

                        label: '${tipPercent.round()}%',

                        onChanged: (value) {
                          setState(() {
                            tipPercent = value;
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // People Counter
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),

                  child: Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,

                    children: [

                      const Text(
                        'Number of People',
                        style: TextStyle(fontSize: 18),
                      ),

                      Row(
                        children: [

                          IconButton(
                            onPressed: () {
                              setState(() {
                                if (people > 1) {
                                  people--;
                                }
                              });
                            },

                            icon: const Icon(Icons.remove_circle),
                          ),

                          Text(
                            '$people',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          IconButton(
                            onPressed: () {
                              setState(() {
                                people++;
                              });
                            },

                            icon: const Icon(Icons.add_circle),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // Results
              const Text(
                'Bill Summary',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Card(
                color: Colors.white,

                child: Padding(
                  padding: const EdgeInsets.all(20),

                  child: Column(
                    children: [

                      resultRow(
                        'Original Bill',
                        bill,
                      ),

                      resultRow(
                        'Total Tip',
                        tip,
                      ),

                      resultRow(
                        'Tip Per Person',
                        tipPerPerson,
                      ),

                      const Divider(),

                      resultRow(
                        'Total Amount',
                        total,
                      ),

                      const Divider(),

                      resultRow(
                        'Amount Per Person',
                        perPerson,
                        highlight: true,
                      ),
                    ],
                  ),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }

  // Result display function
  Widget resultRow(
    String title,
    double amount, {
    bool highlight = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,

        children: [

          Text(
            title,
            style: TextStyle(
              fontSize: highlight ? 18 : 16,
              fontWeight:
                  highlight ? FontWeight.bold : FontWeight.normal,
            ),
          ),

          Text(
            '₹ ${amount.toStringAsFixed(2)}',
            style: TextStyle(
              fontSize: highlight ? 22 : 16,
              fontWeight: FontWeight.bold,
              color: highlight ? Colors.blue : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
