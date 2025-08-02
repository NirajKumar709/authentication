import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class FutBuilder extends StatefulWidget {
  const FutBuilder({super.key});

  @override
  State<FutBuilder> createState() => _FutBuilderState();
}

class _FutBuilderState extends State<FutBuilder> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Future Builder"),
        centerTitle: true,
        backgroundColor: Colors.orange,
      ),
      body: FutureBuilder(
        future: FirebaseFirestore.instance.collection("data_store").get(),
        builder: (context, Mydata) {
          if (Mydata.hasData) {
            var document = Mydata.data!.docs;
            print(document);
            return ListView.builder(
              itemCount: document.length,
              itemBuilder: (context, index) => Row(
                children: [
                  Text(
                    "${document[index]["Email"]}",
                    style: TextStyle(fontSize: 18),
                  ),
                  Text(
                    "${document[index]["Password"]}",
                    style: TextStyle(fontSize: 18),
                  )
                ],
              ),
            );
          }
          return CircularProgressIndicator();
        },
      ),
    );
  }
}
