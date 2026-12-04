/// Application-level configuration for a map tile source.
///
/// Presentation receives a source definition rather than embedding a provider
/// endpoint in a widget. This keeps future Mapbox or gateway substitutions at
/// the application boundary.
abstract interface class MapTileSource {
  String get urlTemplate;
  String get userAgentPackageName;
  String get attribution;
}

class OpenStreetMapTileSource implements MapTileSource {
  const OpenStreetMapTileSource();

  @override
  String get urlTemplate => 'https://tile.openstreetmap.org/{z}/{x}/{y}.png';

  @override
  String get userAgentPackageName => 'com.chronosofthenile.app';

  @override
  String get attribution => 'OpenStreetMap contributors';
}

const MapTileSource productionMapTileSource = OpenStreetMapTileSource();
