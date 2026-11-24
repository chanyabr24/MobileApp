import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chanya World',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: const Color.fromARGB(255, 247, 139, 32)),
      ),
      home: const MyHomePage(title: 'Chanya Shop'),
      debugShowCheckedModeBanner: false,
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
  @override
  Widget build(BuildContext context) {
   
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: priceTextField(),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: amountTextField(),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: moneyTextField(),
          ),
        ],
      ),
    );

  }

  Widget priceTextField(){
    return TextField(
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        labelText: "price per item",
      ),
      keyboardType: TextInputType.number,
      inputFormatters: <TextInputFormatter>[FilteringTextInputFormatter.digitsOnly,
      ],
    );
  }

  Widget amountTextField(){
    return TextField(
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        labelText: "amount of items",
      ),
    keyboardType: TextInputType.number,
      inputFormatters: <TextInputFormatter>[FilteringTextInputFormatter.digitsOnly,
      ],
    );
  }

  Widget moneyTextField(){
    return TextField(
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        labelText: "get money",
      ),
    keyboardType: TextInputType.number,
      inputFormatters: <TextInputFormatter>[FilteringTextInputFormatter.digitsOnly,
      ],
    );
  }

  Widget calculateButton() {
    return ElevatedButton(onPressed: () {}, child: Text("Calculate Total"));
  }

  Widget showTotalText() {
    return Text("total : Baht");
  }
}
