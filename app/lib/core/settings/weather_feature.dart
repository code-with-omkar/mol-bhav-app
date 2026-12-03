/// Weather is hidden until there is a real forecast feed: the only forecast the
/// app can show today is the made-up development one. Switch on at build time
/// with `--dart-define=WEATHER=true`; that build also needs the Android
/// location permission put back in `AndroidManifest.xml`.
const bool weatherEnabled = bool.fromEnvironment('WEATHER');
