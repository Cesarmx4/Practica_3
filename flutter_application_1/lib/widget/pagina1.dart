

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_application_1/widget/centro.dart';
import 'package:flutter_application_1/widget/derecho.dart';
import 'package:flutter_application_1/widget/izquierdo.dart';

class Pagina1 extends StatefulWidget{
  const Pagina1({super.key});
  @override
  State <StatefulWidget> createState(){
    return Disenio();
  }
} 

class Disenio extends State<Pagina1> {
  int _index = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("ButtonNavigattorBar",
          style: TextStyle(
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 41, 90, 43),
        centerTitle: true,
      ),
      body: _index == 0 ? Izquierdo(): (_index == 1 ? Centro():Derecho()),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.grey,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.airlines),
            label: "Izquiero",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.add_call),
            label: "Centro",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.zoom_out),
            label: "Derecho",
          ),
        ],

        currentIndex: _index,
        selectedItemColor: Colors.deepPurple,
        onTap: (index){
          setState(() {
            _index = index;
          });       
        }
      ),
    );
  }
}