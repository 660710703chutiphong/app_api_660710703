import 'package:flutter/material.dart';

class AqiCard extends StatelessWidget{
  AqiCard({super.key, required this.aqiValue});
  final int aqiValue;
  @override
  Widget build(BuildContext context){
    Color aqiColor;
    String aqiStatus;
    String Aqidetails;
    if(aqiValue <= 50){
      aqiColor = Colors.green;
      aqiStatus = 'Good';
      Aqidetails = 'Air quality is considered satisfactory, and air pollution poses little or no risk.';
    } else if(aqiValue <= 100){
      aqiColor = const Color.fromARGB(255, 246, 221, 0);
      aqiStatus = 'Moderate';
      Aqidetails = 'Air quality is acceptable; however, there may be a moderate health concern for a very small number of people who are unusually sensitive to air pollution.';
    } else if(aqiValue <= 150){
      aqiColor = Colors.orange;
      aqiStatus = 'Unhealthy for Sensitive Groups';
      Aqidetails = 'Members of sensitive groups may experience health effects. The general public is not likely to be affected.';
    } else if(aqiValue <= 200){
      aqiColor = Colors.red;
      aqiStatus = 'Unhealthy';
      Aqidetails = 'Everyone may begin to experience health effects; members of sensitive groups may experience more serious health effects.';
    } else if(aqiValue <= 300){
      aqiColor = Colors.purple;
      aqiStatus = 'Very Unhealthy';
      Aqidetails = 'Health alert: everyone may experience more serious health effects.';
    } else {
      aqiColor = Colors.brown;
      aqiStatus = 'Hazardous';
      Aqidetails = 'Health warnings of emergency conditions. The entire population is more likely to be affected.';
    }
    return Card(
      color: aqiColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.only(top:30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'AQI: $aqiValue',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: const Color.fromARGB(255, 255, 255, 255),
              ),
            ),
            SizedBox(height: 8),
            Text(
              aqiStatus,
              style: TextStyle(
                fontSize: 16,
                color: const Color.fromARGB(234, 255, 255, 255),
              ),
            ),
            SizedBox(height: 8),
            Text(
              Aqidetails,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              maxLines: 5,
              style: TextStyle(
                fontSize: 14,
                color: const Color.fromARGB(234, 255, 255, 255),
              ),
            )
          ],
        ),
      ),
    );
  }
}