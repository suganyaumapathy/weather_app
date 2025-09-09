
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'weather_controller.dart';
import 'login_screen.dart';

class HomeScreen extends StatelessWidget {
  final WeatherController weatherController = Get.put(WeatherController());
  final TextEditingController cityController = TextEditingController();
  final box = GetStorage();

  // Funny messages list
  final List<String> funnyMessages = [
    "🌍 Where on Earth do you want the weather?",
    "☁️ Looking for clouds or sunshine? Search away!",
    "🌞 Fun fact: The sun is still hot! Search for your city.",
    "☔ Rain or shine, this app has your back!",
    "🔥 It's getting hot in here... or is it? Search to find out!",
    "💨 Windy today? Only one way to know. Search!",
    "❄️ Winter is coming... but is it here yet? Search now!",
    "🌎 The weather knows no borders... but you need to enter one!",
    "🔍 The forecast isn't gonna find itself! Search for a city.",
    "🚀 Houston, do we have good weather? Try searching!"
  ];

  @override
  Widget build(BuildContext context) {
    String userEmail = box.read('email') ?? "No Email";
    final Random random = Random();
    String randomMessage = funnyMessages[random.nextInt(funnyMessages.length)];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Weather App"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),

      // ✅ Drawer with Logout & Dark Mode Toggle
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              accountName: const Text("Welcome!"),
              accountEmail: Text(userEmail),
              currentAccountPicture: const CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.person, color: Colors.blue, size: 40),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home, color: Colors.blue),
              title: const Text("Home"),
              onTap: () {
                Get.back();
              },
            ),
            ListTile(
              leading: Icon(Get.isDarkMode ? Icons.dark_mode : Icons.light_mode, color: Colors.blue),
              title: Text(Get.isDarkMode ? "Dark Mode" : "Light Mode"),
              onTap: () {
                bool isDarkMode = Get.isDarkMode;
                Get.changeThemeMode(isDarkMode ? ThemeMode.light : ThemeMode.dark);
                box.write('isDarkMode', !isDarkMode);
              },
            ),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text("Logout"),
              onTap: () {
                box.write('isLoggedIn', false);
                Get.offAll(LoginScreen());
              },
            ),
          ],
        ),
      ),

      body: Container(
        color: Colors.lightBlue[100],
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),

            // Search Box
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: cityController,
                    decoration: InputDecoration(
                      hintText: "Enter City",
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      prefixIcon: const Icon(Icons.search),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () {
                    if (cityController.text.isNotEmpty) {
                      weatherController.getData(cityController.text);
                    }
                  },
                  child: const Text("Search"),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Show funny messages before search, weather after search
            Obx(() {
              if (weatherController.data.isEmpty) {
                return Center(
                  child: Text(
                    randomMessage, // Show random funny message
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                );
              }

              if (weatherController.data.containsKey('error')) {
                return Center(
                  child: Text(
                    "❌ ${weatherController.data['error']}",
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.red),
                  ),
                );
              }

              var data = weatherController.data;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    data['name'] ?? 'Unknown City',
                    style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "${data['main']['tempCelsius']}°C / ${data['main']['tempFahrenheit']}°F",
                    style: const TextStyle(fontSize: 22),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    data['weather'] ?? 'Unknown Weather',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 20),
                  _weatherInfo("Humidity", "${data['main']['humidity']}%"),
                  _weatherInfo("Pressure", "${data['main']['pressure']} hPa"),
                  _weatherInfo("Wind Speed", "${data['wind']['speed']} m/s"),
                  const SizedBox(height: 20),
                  _weatherInfo("🌅 Sunrise", data['sys']['sunrise']),
                  _weatherInfo("🌇 Sunset", data['sys']['sunset']),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _weatherInfo(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5.0),
      child: Column(
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          Text(value, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}
