import 'package:flutter/material.dart';

class NotaBeli extends StatelessWidget {
  const NotaBeli({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("Nota Beli"),),
      ),
      body: Column(
        children: [
          ElevatedButton(onPressed: (){
            Navigator.pushNamed(context, "/form_smartphone");
          }, child: Text("Kembali"))
        ],
      ),
    );
  }
}
