/// Weather service.
///
/// Fetches current/seasonal weather (temperature, rainfall, humidity) for a
/// farm location from the external weather API. Responses are cached briefly
/// to limit API calls, and failures are handled gracefully so core trading
/// is never blocked on weather (see README > Weather Integration).
class WeatherService {
  WeatherService._();

  static final WeatherService instance = WeatherService._();

  /// Current weather for [location].
  Future<Map<String, dynamic>?> currentWeather(String location) async {
    // Placeholder: implement with http/dio + AppConfig.weatherApiKey.
    return null;
  }
}
