import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class StremBuilder extends StatefulWidget {
  const StremBuilder({super.key});

  @override
  State<StremBuilder> createState() => _FutBuilderState();
}

class _FutBuilderState extends State<StremBuilder> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Stream Builder"),
        centerTitle: true,
        backgroundColor: Colors.orange,
      ),
      body: StreamBuilder(
        stream: FirebaseFirestore.instance.collection("data_store").snapshots(),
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
