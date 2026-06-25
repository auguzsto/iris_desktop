// ignore_for_file: use_build_context_synchronously

import 'package:desktop/domain/patients.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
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
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Desktop")),
      floatingActionButton: FloatingActionButton.extended(onPressed: () async => await add(context), label: Text("Add")),
      body: FutureBuilder(
        future: Patients.all(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          
          final content = snapshot.data!.content["result"];
          final isResultEmpty = content.isEmpty;
          if (isResultEmpty) {
            return Center(child: Text("Empty"));
          }
          
          return ListView.builder(itemCount: content.length, itemBuilder: (context, index) {
            final patients = content[index];
            return ListTile(
              leading: Text(patients["ID"]),
              title: Text(patients["Fullname"]),
              trailing: IconButton(
                onPressed: () async => await delete(int.parse(patients["ID"])), 
                icon: Icon(Icons.delete, color: Colors.red)
              ),
            );
          });
        },
      ),
    );
  }

  Future add(BuildContext context) {
    return showDialog(context: context, builder: (context) {
      final fullname = TextEditingController();
      return AlertDialog(
        title: Text("Add Patients"),
        content: TextField(controller: fullname),
        actions: [
          ElevatedButton.icon(
            onPressed: () async {
              await Patients.add(fullname.text);
              setState(() {});
              Navigator.pop(context);
            },
            label: Text("Save")
          ),
        ],
      );
    });
  }

  Future delete(int id) async {
    await Patients.delete(id);
    setState(() {});
  }
}
