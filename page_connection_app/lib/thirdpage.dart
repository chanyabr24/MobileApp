import 'package:material_ui/material_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:page_connection_app/main.dart';
import 'package:page_connection_app/secondpage.dart';

class ThirdPage extends StatefulWidget {
  final int num;
  final String text;
  final bool boolean;

  ThirdPage({super.key,
  required this.num,
  required this.text,
  required this.boolean
  });

  @override
  State<ThirdPage> createState() => _ThirdPageState();
}

class _ThirdPageState extends State<ThirdPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Third Page"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          children: [
            Text("Third Page"),
            SizedBox(height: 24),
            Text(''' 
            ThirdPage \n\n
            num: ${widget.num},
            text: ${widget.text},
            boolean: ${widget.boolean}
            '''),
            SizedBox(height: 24),
            btntoMainPage(context),
            btntoSecondPage(context),
            btnBack(context),
          ],
        ),
      ),
    );
  }

  Widget btntoMainPage(BuildContext context) => TextButton(
    onPressed: () => Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MyHomePage(title: "Page Connection"),
      ),
    ),
    child: Text("Go to Main page"),
  );

  Widget btntoSecondPage(BuildContext context) => TextButton(
    onPressed: () => Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => SecondPage(studentid: 11111,)),
    ),
    child: Text("Go to Second page"),
  );

  Widget btnBack(BuildContext context) => TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text("Go Back"),
      );
}

