/// App configuration.
///
/// Secrets are never hard-coded. Values are injected at build time with
/// `--dart-define` (see README > Environment Configuration) and read with
/// `String.fromEnvironment`. Fall back to sensible defaults for local dev.
class AppConfig {
  static const String appName = 'Falful Bebashaye';

  static String get supabaseUrl =>
      String.fromEnvironment('SUPABASE_URL', defaultValue: '');

  static String get supabaseAnonKey =>
      String.fromEnvironment('SUPABASE_ANON_KEY', defaultValue: '');

  static String get weatherApiKey =>
      String.fromEnvironment('WEATHER_API_KEY', defaultValue: '');
}
