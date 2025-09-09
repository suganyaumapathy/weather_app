
import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

class WeatherController extends GetxController {
  var data = {}.obs; // Start with empty data
  static const String apiKey = 'b483229d19389f9ff99b806f205ce4d8';

  Future<void> getData(String city) async {
    try {
      final response = await http.get(Uri.parse(
          'https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apiKey&mode=json&units=imperial'));

      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);

        // Convert temperature
        double tempFahrenheit = jsonResponse['main']['temp'];
        double tempCelsius = (tempFahrenheit - 32) * 5 / 9;

        // Convert sunrise & sunset times
        String sunriseTime = '';
        String sunsetTime = '';

        if (jsonResponse['sys'] != null) {
          var sunrise = DateTime.fromMillisecondsSinceEpoch(
              jsonResponse['sys']['sunrise'] * 1000);
          var sunset = DateTime.fromMillisecondsSinceEpoch(
              jsonResponse['sys']['sunset'] * 1000);

          sunriseTime = DateFormat('hh:mm a').format(sunrise);
          sunsetTime = DateFormat('hh:mm a').format(sunset);
        }

        // ✅ Update data safely
        data.value = {
          'name': jsonResponse['name'],
          'weather': jsonResponse['weather'][0]['main'],
          'description': jsonResponse['weather'][0]['description'],
          'main': {
            'tempCelsius': tempCelsius.toStringAsFixed(2),
            'tempFahrenheit': tempFahrenheit.toStringAsFixed(2),
            'humidity': jsonResponse['main']['humidity'],
            'pressure': jsonResponse['main']['pressure'],
          },
          'sys': {
            'sunrise': sunriseTime,
            'sunset': sunsetTime,
          },
          'wind': {
            'speed': jsonResponse['wind']['speed'],
          }
        };

        print("✅ City: ${jsonResponse['name']}");
      } else {
        data.value = {'error': 'City not found! Please try again.'};
      }
    } catch (e) {
      data.value = {'error': 'Error fetching data. Check your internet!'};
    }
  }
}
