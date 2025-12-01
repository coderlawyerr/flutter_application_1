import 'package:flutter/material.dart';


class LossListPage extends StatelessWidget {
  const LossListPage({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Kayıp Eşyalar"),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => Navigator.pushReplacementNamed(context, "/createLoss"),
          )
        ],
      ),
  
    );
  }
}
