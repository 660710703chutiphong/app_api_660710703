class Api_token_data{
  final String? status;
  final int? aqidata;
  final String? city_name;
  final double? geo_left;
  final double? geo_right;
  final String? timeFormat;
  final double? temp;
  final double? wind;
  final double? humidity;
  final double? pressure;

  Api_token_data({this.status,this.aqidata,this.city_name,this.geo_left,this.geo_right,this.timeFormat,this.temp, this.wind,this.humidity,this.pressure});

  factory Api_token_data.fromJson(Map<String, dynamic> json) {
  final data = json['data'];
  print('we are called');
  return Api_token_data(
    status: json['status'],
    aqidata: data?['aqi'],
    city_name: data?['city']?['name'],
    geo_left: (data?['city']?['geo']?[0])?.toDouble(),
    geo_right: (data?['city']?['geo']?[1])?.toDouble(),
    timeFormat: data?['time']?['s'],
    temp: (data?['iaqi']?['t']?['v'])?.toDouble(),
    wind: (data?['iaqi']?['w']?['v'])?.toDouble(),
    humidity: (data?['iaqi']?['h']?['v'])?.toDouble(),
    pressure: (data?['iaqi']?['p']?['v'])?.toDouble(),
  );
}

  
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['data'] = {
      'aqi': aqidata,
      'city': {
        'name': city_name,
        'geo': [geo_left, geo_right],
      },
      'time': {
        's': timeFormat,
      },
      'iaqi': {
        't': {'v': temp},
      },
    };
    return data;
  }
}
