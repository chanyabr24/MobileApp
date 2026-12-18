import 'package:material_ui/material_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:page_connection_app/thirdpage.dart';
import 'package:page_connection_app/main.dart';

class SecondPage extends StatefulWidget {
  final int studentid;
  const SecondPage({super.key, required this.studentid});

  @override
  State<SecondPage> createState() => _SecondPageState();
}

class _SecondPageState extends State<SecondPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Second Page"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          children: [
            Text("Second Page"),
            SizedBox(height: 24,),
            Text('Student: ${widget.studentid}'),
            btntoMainPage(context),
            btntoThirdPage(context),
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

  Widget btntoThirdPage(BuildContext context) => TextButton(
    onPressed: () => Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ThirdPage(num: 0, text:'from second page', boolean: true,)),
    ),
    child: Text("Go to Third page"),
  );

  Widget btnBack(BuildContext context) => TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text("Go Back"),
      );
}


