import 'package:material_ui/material_ui.dart';
import 'secondPage.dart';
import 'thirdPage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Routing Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: '/',
      routes: {
        '/':(context) => MyHomePage(title: "Routing Demo Home Page"),
        '/page2' :(context) => SecondPage(),
        '/page3' :(context) => ThirdPage()
      },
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
      body: Center(
        child: Column(
          children: [
            Text("This is main Page"),
            btntoSecondPage(context),
            btntoThirdPage(context),
          ],
        ),
      ),
    );
  }

  Widget btntoSecondPage(BuildContext context) => TextButton(
        onPressed: () => Navigator.pushNamed(context, '/page2'),
        child: Text("Go to Second Page"),
      );

  Widget btntoThirdPage(BuildContext context) => TextButton(
        onPressed: () => Navigator.pushNamed(context, '/page3'),
        child: Text("Go to Third Page"),
      );
}

