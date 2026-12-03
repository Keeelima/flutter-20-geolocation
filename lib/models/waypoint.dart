import 'package:geolocator/geolocator.dart';

class Waypoint {
  final String name;
  final double latitude;
  final double longitude;

  const Waypoint({
    required this.name,
    required this.latitude,
    required this.longitude,
  });

  /// Calcula a distância entre uma posição atual e este waypoint.
  double distancePara(double latitudeAtual, double longitudeAtual) {
    return Geolocator.distanceBetween(
      latitudeAtual,
      longitudeAtual,
      latitude,
      longitude,
    );
  }

  /// Calcula o azimute entre uma posição atual e este waypoint.
  double bearingPara(double latitudeAtual, double longitudeAtual) {
    final bearing = Geolocator.bearingBetween(
      latitudeAtual,
      longitudeAtual,
      latitude,
      longitude,
    );

    return (bearing + 360) % 360;
  }
}
