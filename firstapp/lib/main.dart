import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:firstapp/details.dart';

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
      theme: ThemeData(
        fontFamily: 'maa',
        colorScheme: .fromSeed(
          seedColor: const Color.fromARGB(255, 247, 139, 32),
        ),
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
  var price = TextEditingController();
  var amount = TextEditingController();
  var change = TextEditingController();
  double _total = 0;
  double _change = 0;

  @override
  Widget build(BuildContext context) {
    List mydata = ['apple', 'banana', 'papaya'];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: ListView.builder(
        itemBuilder: (BuildContext context, int index) {
          return Card(
          child: ListTile(
            leading: FlutterLogo(),
            title: Text(mydata[index]),
            onTap: () {
              Navigator.push(context,MaterialPageRoute(builder: (context) => const DetailsPage()));
            },
          ),
          );
        },
        itemCount: mydata.length,
      ),
    );
  }
}
/*
      Column(
        children: [
          Text(
            'Chanya Shop',
            style: TextStyle(
              fontFamily: 'maa',
              fontSize: 40,
              fontWeight: FontWeight.bold,
              backgroundColor: const Color.fromARGB(255, 255, 234, 149),
              fontStyle: FontStyle.italic,
              color: Colors.blue,
            ),
          ),
          Image.asset("assets/cat.jpg"),
          priceTextField("price per item", price),
          SizedBox(height: 20),
          priceTextField("amount of item", amount),
          SizedBox(height: 20),
          calculateButton(),
          showTotalText(),
          priceTextField("get money", change),
          calculateChangeButton(),
          showChangeText(),
        ],
      ),
    );
  }

  Widget priceTextField(String text, TextEditingController control) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
        controller: control,
        // style: TextStyle(fontFamily: 'maa'),
        decoration: InputDecoration(
          border: OutlineInputBorder(),
          labelText: text,
        ),
        keyboardType: TextInputType.number,
        inputFormatters: <TextInputFormatter>[
          FilteringTextInputFormatter.digitsOnly,
        ],
      ),
    );
  }

  Widget calculateButton() {
    return ElevatedButton(
      onPressed: () {
        if (price.text.isNotEmpty && amount.text.isNotEmpty) {
          setState(() {
            _total = double.parse(price.text) * double.parse(amount.text);
          });
        }
      },
      child: Text("Calculate Total"),
    );
  }

  Widget calculateChangeButton() {
    return ElevatedButton(
      onPressed: () {
        if (price.text.isNotEmpty && amount.text.isNotEmpty) {
          _change = double.parse(change.text) - _total;
          if (_change < 0) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text("money is not enough")));
          } else
            setState(() {
              //  _change;
            });
        }
      },
      child: Text("Calculate Change"),
    );
  }

  Widget showTotalText() {
    return Text('Total: $_total Bath');
  }

  Widget showChangeText() {
    return Text('Change: $_change Bath');
  }
}

*/
