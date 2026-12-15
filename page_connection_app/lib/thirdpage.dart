import 'package:material_ui/material_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:page_connection_app/main.dart';
import 'package:page_connection_app/secondpage.dart';

class ThirdPage extends StatefulWidget {
  const ThirdPage({super.key});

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
      MaterialPageRoute(builder: (context) => SecondPage()),
    ),
    child: Text("Go to Second page"),
  );

  Widget btnBack(BuildContext context) => TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text("Go Back"),
      );
}

