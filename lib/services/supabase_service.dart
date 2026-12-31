/// Thin wrapper around the Supabase client.
///
/// Initialises Supabase with the URL and anon key injected via
/// `--dart-define` (see README > Environment Configuration). The anon key is
/// safe to ship in the client because Row Level Security (RLS) protects the
/// data — the service_role key must never be used here.
class SupabaseService {
  SupabaseService._();

  static final SupabaseService instance = SupabaseService._();

  bool _initialized = false;

  Future<void> initialize() async {
    if (_initialized) return;
    // Example (uncomment when supabase_flutter is added to pubspec):
    // await Supabase.initialize(
    //   url: AppConfig.supabaseUrl,
    //   anonKey: AppConfig.supabaseAnonKey,
    // );
    _initialized = true;
  }
}
