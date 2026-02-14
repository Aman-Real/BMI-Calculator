import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      home: const MyHomePage(title: 'BMI Calulator'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  var weightcontroller = TextEditingController();
  var feetcontroller = TextEditingController();
  var inchcontroller = TextEditingController();

  var result = "";

  var bgcolor = Colors.indigo.shade200;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Container(
        color: bgcolor,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Center(
            child: Container(
              width: 325,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'BMI',
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                  TextField(
                    controller: weightcontroller,
                    decoration: InputDecoration(
                      label: Text(
                        'Enter your weight in KGs:',
                        style: TextStyle(fontSize: 16),
                      ),
                      prefixIcon: Icon(Icons.line_weight),
                    ),
                    keyboardType: TextInputType.number,
                  ),

                  const SizedBox(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Enter your height: ',
                        style: TextStyle(fontSize: 16),
                      ),
                      Expanded(
                        child: TextField(
                          controller: feetcontroller,
                          decoration: InputDecoration(
                            label: Text('Ft.', style: TextStyle(fontSize: 16)),
                            prefixIcon: Icon(Icons.feed_outlined),
                          ),
                          keyboardType: TextInputType.number,
                        ),
                      ),

                      const SizedBox(width: 10),

                      Expanded(
                        child: TextField(
                          controller: inchcontroller,
                          decoration: InputDecoration(
                            label: Text('Inch', style: TextStyle(fontSize: 16)),
                          ),
                          keyboardType: TextInputType.number,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 16),

                  ElevatedButton(
                    onPressed: () {
                      var weight = weightcontroller.text.toString();
                      var feet = feetcontroller.text.toString();
                      var inch = inchcontroller.text.toString();

                      if (weight != "" && feet != "" && inch != "") {
                        var iWeight = int.parse(weight);
                        var iFeet = int.parse(feet);
                        var iInch = int.parse(inch);

                        var tInch = (iFeet * 12) + iInch;

                        var tcentimeter = tInch * 2.54;
                        var tmeter = tcentimeter / 100;

                        var bmi = iWeight / (tmeter * tmeter);

                        var mssg = "";
                        if (bmi > 30) {
                          mssg = "Obese category🫃";
                          bgcolor = Colors.red;
                        } else if (bmi > 18.5 && bmi < 24.9) {
                          mssg = "Normal category💪";
                          bgcolor = Colors.green;
                        } else if (bmi > 25 && bmi < 29.9) {
                          mssg = "Overweight category⏲️";
                          bgcolor = Colors.orange;
                        } else {
                          mssg = "Underweight category🦴";
                          bgcolor = Colors.blueAccent;
                        }
                        setState(() {
                          result =
                              "Your BMI is ${bmi.toStringAsFixed(2)}.($mssg)";
                        });
                      } else {
                        setState(() {
                          result = "Please fill all the required blanks!!";
                        });
                      }
                    },
                    child: Text('Calculate'),
                  ),

                  SizedBox(height: 16),

                  Text(result, style: TextStyle(fontSize: 16)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
