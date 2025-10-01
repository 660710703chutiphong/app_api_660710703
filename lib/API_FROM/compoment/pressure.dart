import 'package:flutter/material.dart';

class Pressure extends StatelessWidget{
  const Pressure({super.key, required this.pressureValue});
  final double pressureValue;
  @override
  Widget build(BuildContext context){
    return Card(
      color: const Color.fromARGB(255, 221, 221, 221),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Image.network(
            'https://cdn-icons-png.flaticon.com/512/177/177494.png',
            width: 25,
            height: 25,
          ),
          SizedBox(width: 10),
          Column(
            children: [
              Text(
                'Pressure',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 0, 0, 0),
                ),
              ),
              SizedBox(height: 5),
              Text(
                '${pressureValue.toStringAsFixed(1)} hPa',
                style: TextStyle(
                  fontSize: 14,
                  color: const Color.fromARGB(179, 0, 0, 0),
                ),
              ),
            ],
          )
        ],
      )
    );
  }
}