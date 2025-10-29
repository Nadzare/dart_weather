import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class Weather {
  String city;
  double temperature;
  double windSpeed;
  String condition;

  Weather({
    required this.city,
    required this.temperature,
    required this.windSpeed,
    required this.condition,
  });

  void display() {
    print("City: $city");
    print("Temperature: $temperature °C");
    print("Wind Speed: $windSpeed km/h");
    print("Condition: $condition");
  }
}

void main() async {
  print("==============================");
  print("=== Weather Info Finder 🌦️ ===");
  print("==============================\n");

  stdout.write("Masukkan nama kota: ");
  String? city = stdin.readLineSync();

  if (city == null || city.isEmpty) {
    print("Nama kota tidak boleh kosong!");
    return;
  }

  await fetchWeather(city);
}

Future<void> fetchWeather(String city) async {
  try {
    final geoUrl =
        "https://geocoding-api.open-meteo.com/v1/search?name=$city&count=1";
    final geoResponse = await http.get(Uri.parse(geoUrl));

    if (geoResponse.statusCode != 200) {
      print("Gagal mendapatkan lokasi kota.");
      return;
    }

    final geoData = jsonDecode(geoResponse.body);
    if (geoData["results"] == null || geoData["results"].isEmpty) {
      print("Kota tidak ditemukan!");
      return;
    }

    final latitude = geoData["results"][0]["latitude"];
    final longitude = geoData["results"][0]["longitude"];
    final name = geoData["results"][0]["name"];

    final weatherUrl =
        "https://api.open-meteo.com/v1/forecast?latitude=$latitude&longitude=$longitude&current_weather=true";
    final weatherResponse = await http.get(Uri.parse(weatherUrl));

    if (weatherResponse.statusCode != 200) {
      print("Gagal mendapatkan data cuaca.");
      return;
    }

    final weatherData = jsonDecode(weatherResponse.body);
    final current = weatherData["current_weather"];

    Weather data = Weather(
      city: name,
      temperature: current["temperature"],
      windSpeed: current["windspeed"],
      condition: getWeatherDescription(current["weathercode"]),
    );

    print("\nHasil:");
    data.display();
  } catch (e) {
    print("Terjadi kesalahan: $e");
  }
}

String getWeatherDescription(int code) {
  if (code == 0) return "Langit cerah ☀️";
  else if (code >= 1 && code <= 3) return "Sebagian berawan ⛅";
  else if (code == 45 || code == 48) return "Berkabut 🌫️";
  else if (code >= 51 && code <= 65) return "Hujan 🌧️";
  else if (code >= 71 && code <= 75) return "Salju ❄️";
  else if (code == 95) return "Badai petir ⛈️";
  else return "Cuaca tidak diketahui 🌍";
}
