import 'package:flutter/material.dart';

class Response extends StatelessWidget {
  final String texto;

  final void Function() onClicked;

  Response(this.texto, this.onClicked);

  Widget build(BuildContext context) {  
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(top: 10),
      child: ElevatedButton(
        onPressed: onClicked, 
        child: Text(texto),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          padding: EdgeInsets.all(15),
          )
        )
    );
  }
}