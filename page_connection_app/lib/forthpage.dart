import 'package:material_ui/material_ui.dart';
import 'package:flutter/widgets.dart';

class ForthPage extends StatelessWidget {
  num telephonenumber;
  ForthPage({super.key, required this.telephonenumber});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Forth Page"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          children: [
            Text("This is page 4th"),
            Text('telephone_number: $telephonenumber'),
            const SizedBox(height: 24),
            btnBack(context),
          ],
        ),
      ),
    );
  }
  Widget btnBack(BuildContext context) => TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text("Go Back"),
      );
}
