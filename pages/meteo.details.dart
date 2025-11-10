import 'package:flutter/material.dart';
import 'package:voyage_vs/menu/drawer.widget.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:intl/intl.dart';

class MeteoDetailsPage extends StatefulWidget {
  final String ville;
  MeteoDetailsPage(this.ville, {super.key});

  @override
  State<MeteoDetailsPage> createState() => _MeteoDetailsPageState();
}

class _MeteoDetailsPageState extends State<MeteoDetailsPage> {
  var meteoData;

  @override
  void initState() {
    super.initState();
    getMeteoData(widget.ville);
  }

  Future<void> getMeteoData(String ville) async {
    print("Météo de la ville de " + ville);
    String url =
        "https://api.openweathermap.org/data/2.5/forecast?q=$ville&appid=c109c07bc4df77a88c923e6407aef864";
    await http.get(Uri.parse(url)).then((resp) {
      setState(() {
        meteoData = json.decode(resp.body);
        print(meteoData);
      });
    }).catchError((err) {
      print(err);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MyDrawer(),
      appBar: AppBar(
        title: Text('Météo à ${widget.ville}'),
        backgroundColor: Colors.blueAccent,
      ),
      body: meteoData == null
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
        itemCount: meteoData['list'].length,
        itemBuilder: (context, index) {
          var meteo = meteoData['list'][index];
          var timestamp = meteo['dt'];
          var dateTime =
          DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);
          var dateFormatted = DateFormat('E dd/MM/yyyy').format(dateTime);
          var heureFormatted = DateFormat('HH:mm').format(dateTime);

          var weather = meteo['weather'][0]['main'];
          var tempKelvin = meteo['main']['temp'];
          var tempCelsius = (tempKelvin - 273.15).toStringAsFixed(1);

          return Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            margin: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "$dateFormatted à $heureFormatted",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.blueGrey[800],
                    ),
                  ),
                  SizedBox(height: 10),
                  Image.asset(
                    "assets/${weather.toString().toLowerCase()}.png",
                    height: 60,
                    width: 60,
                  ),
                  SizedBox(height: 10),
                  Text(
                    "État : $weather",
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.grey[700],
                    ),
                  ),
                  SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.thermostat, color: Colors.redAccent, size: 20),
                      SizedBox(width: 4),
                      Text(
                        "$tempCelsius°C",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.redAccent,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );

        },
      ),
    );
  }
}
