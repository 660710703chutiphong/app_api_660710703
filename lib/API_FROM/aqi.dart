import 'dart:convert';

import 'package:app_api_660710703/API_FROM/compoment/AQI_Card.dart';
import 'package:app_api_660710703/API_FROM/compoment/humidity.dart';
import 'package:app_api_660710703/API_FROM/compoment/pressure.dart';
import 'package:app_api_660710703/API_FROM/compoment/wind.dart';
import 'package:app_api_660710703/model/Api_token_data.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'compoment/Temperature.dart';

class Api_Page extends StatefulWidget {
  const Api_Page({super.key});

  @override
  State<Api_Page> createState() => _ApiPageState();
}

class _ApiPageState extends State<Api_Page> {
  Api_token_data? api_data;
  @override
  void initState() {
    super.initState();
    fetchData();
  }

  void fetchData() async {
  final response = await http.get(
    Uri.parse("https://api.waqi.info/feed/here/?token=405cd6ee881f189b9dae064415a673e97a8cb9f7"),
  );

  print('Response status: ${response.statusCode}');
  if (response.statusCode == 200) {
    final Map<String, dynamic> jsonResponse =
        json.decode(response.body) as Map<String, dynamic>;

    print("jsonResponse: $jsonResponse");

    final Api_token_data data = Api_token_data.fromJson(jsonResponse);

    print("data: ${data.city_name}, AQI: ${data.aqidata}");

    setState(() {
      api_data = data;
    });
  } else {
    throw Exception("Failed to load data");
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Air Quality Index',
          style: TextStyle(
            color: Color.fromARGB(255, 0, 0, 0),
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
      ),
      body: Container(
        color: Color(0xFFFFD1E5),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 450,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          spreadRadius: 2,
                          blurRadius: 5,
                          offset: Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(10.0),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Image.network(
                                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR6rpr048OoT8-QACQzH5OgpSQZ7RvCI6OviQ&s',
                                height: 50,
                                width: 50,
                              ),
                              SizedBox(width: 5),
                              Expanded(
                                child: Text(
                                  api_data?.city_name ?? 'Loading...',
                                  style: TextStyle(
                                    fontSize: 20,
                                    color: const Color.fromARGB(255, 0, 0, 0),
                                  ),
                                  textAlign: TextAlign.center,
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 3,
                                  softWrap: true,
                                ),
                              ),
                              SizedBox(width: 5),
                            ],
                          ),
                          SizedBox(height: 2),
                          Text("Geo: ${api_data?.geo_left} ${api_data?.geo_right}", textAlign: TextAlign.center,style: TextStyle(fontSize: 10,color: Colors.blueAccent,decoration: TextDecoration.underline ),)
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Container(
                width: 260,
                height: 250,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      spreadRadius: 2,
                      blurRadius: 5,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                padding: EdgeInsets.all(10.0),
                child: AqiCard(aqiValue: api_data?.aqidata ?? 0),
              ),
              SizedBox(height: 20),
              Container(
                width: 280,
                height: 135,
                padding: EdgeInsets.all(10.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      spreadRadius: 2,
                      blurRadius: 5,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Temperature(tempValue: api_data?.temp ?? 0),
                        Humidity(humidityValue: api_data?.humidity ?? 0),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Wind(windValue: api_data?.wind ?? 0),
                        Pressure(pressureValue: api_data?.pressure ?? 0),
                      ],
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
