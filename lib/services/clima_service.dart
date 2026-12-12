import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:cerradovivo/models/clima.dart';

const Map<String, (double, double)> lugares = {
  "Brasília(DF)": (-15.78, -47.93),
  "Goiânia(GO)": (-16.68, -49.25),
  "Cuiabá(MT)": (-15.60, -56.10),
  "Palmas(TO)": (-10.17, -48.33),
  "Campo Grande(MS)": (-20.45, -53.63),
};

String lugarEscolhido = "Brasília(DF)";

class ClimaService {
  Future<Clima> buscar({double? lat, double? long}) async {
    final coords = lugares[lugarEscolhido]!;
    final latitude = lat ?? coords.$1;
    final longitude = long ?? coords.$2;

    final uri = Uri.https('api.open-meteo.com', '/v1/forecast', {
      'latitude': latitude.toString(),
      'longitude': longitude.toString(),
      'current': 'temperature_2m,relative_humidity_2m',
      'timezone': 'America/Sao_Paulo',
    });

    final response = await http.get(uri).timeout(const Duration(seconds: 10));
    if (response.statusCode != 200) {
      throw Exception('(${response.statusCode}) Falha ao buscar clima');
    }

    return Clima.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
  }
}