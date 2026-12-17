import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(
          seedColor: Colors.green,
          primary: Colors.white,
          onPrimary: Colors.orange,
        ),
        textTheme: ThemeData.light().textTheme.apply(
          bodyColor: Colors.white,
          displayColor: Colors.white,
        ),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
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
  int _result = 0;
  void _handleButtonPress(String text) {
    setState(() {
      switch (text) {
        case value:
          break;
        default:
      }
    });
  }

  double _calculate(double operand, String operator, double operand2) {
    double _answer;
    switch (operator) {
      case '/':
        if (operand2 == 0) {
          _answer = double.nan;
          break;
        }
        _answer = operand / operand2;
        break;
      case '+':
        _answer = operand + operand2;
        break;
      case '-':
        _answer = operand - operand2;
        break;
      case '*':
        _answer = operand * operand2;
        break;
      case '%':
        _answer = operand % operand2;
        break;
      default:
    }
    return;
  }

  Widget _buildKey(String text) {
    int _gray = 0xFF363242;
    int _orange = 0xFF925424;
    int _color;
    switch (text) {
      case "C":
      case "±":
      case "%":
      case "/":
      case "×":
      case "-":
      case "+":
        _color = _orange;
        break;
      default:
        _color = _gray;
    }

    return ElevatedButton(
      onPressed: () => _handleButtonPress(text),

      style: ElevatedButton.styleFrom(
        backgroundColor: Color(_color),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        minimumSize: Size(100, 100),

        maximumSize: Size(400, 400),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 50, color: Colors.white),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 0, 0, 0),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            const Text('Result'),
            Text('$_result', style: Theme.of(context).textTheme.headlineMedium),

            // GridView automatically handles the responsive sizing and spacing
            GridView.count(
              shrinkWrap: true, // Allows GridView to be used inside a Column
              crossAxisCount: 4,
              mainAxisSpacing: 12, // Vertical spacing between rows
              crossAxisSpacing: 12, // Horizontal spacing between buttons
              children: [
                'C',
                '±',
                '%',
                '/',
                '7',
                '8',
                '9',
                '×',
                '4',
                '5',
                '6',
                '-',
                '1',
                '2',
                '3',
                '+',
                '0',
                '.',
                '=',
              ].map(_buildKey).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
