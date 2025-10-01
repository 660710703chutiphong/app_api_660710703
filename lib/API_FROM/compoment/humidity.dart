import 'package:flutter/material.dart';

class Humidity extends StatelessWidget{
  const Humidity({super.key, required this.humidityValue});
  final double humidityValue;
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
            'https://static.thenounproject.com/png/1957538-200.png',
            width: 25,
            height: 25,
          ),
          SizedBox(width: 10),
          Column(
            children: [
              Text(
                'Humidity',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 0, 0, 0),
                ),
              ),
              SizedBox(height: 5),
              Text(
                '${humidityValue.toStringAsFixed(1)} %',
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