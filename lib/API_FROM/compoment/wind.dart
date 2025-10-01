import 'package:flutter/material.dart';

class Wind extends StatelessWidget{
  const Wind({super.key, required this.windValue});
  final double windValue;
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
            'https://cdn-icons-png.flaticon.com/512/517/517287.png',
            width: 25,
            height: 25,
          ),
          SizedBox(width: 10),
          Column(
            children: [
              Text(
                'Wind Speed',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 0, 0, 0),
                ),
              ),
              SizedBox(height: 5),
              Text(
                '${windValue.toStringAsFixed(1)} m/s',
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