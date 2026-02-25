class ServerModel {
  final String name;
  final String countryCode;
  final int locationCount;
  final int pingMs;
  final bool isConnected;

  const ServerModel({
    required this.name,
    required this.countryCode,
    required this.locationCount,
    required this.pingMs,
    this.isConnected = false,
  });
}
