import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';

class GetsStorage extends StatefulWidget {
  const GetsStorage({super.key});

  @override
  State<GetsStorage> createState() => _GetsStorageState();
}

class _GetsStorageState extends State<GetsStorage> {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();

  final gs = GetsStorage();

  saveData() async {
    
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Get Storage",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: email,
              decoration: InputDecoration(
                  hintText: "Enter Email", prefixIcon: Icon(Icons.email)),
            ),
            SizedBox(
              height: 30,
            ),
            TextField(
              controller: password,
              decoration: InputDecoration(
                hintText: "Enter Password",
                prefixIcon: Icon(Icons.password_rounded),
              ),
            ),
            SizedBox(
              height: 30,
            ),
            ElevatedButton(
              onPressed: () {},
              child: SizedBox(
                height: 50,
                width: 150,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 10,
                  children: [Icon(Icons.save_as_outlined), Text("Save Data")],
                ),
              ),
            ),
            SizedBox(
              height: 30,
            ),
            ElevatedButton(
              onPressed: () {},
              child: SizedBox(
                height: 50,
                width: 150,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 10,
                  children: [
                    Icon(Icons.smart_display_outlined),
                    Text("Print Data")
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
