class AppConfig {
  static const String appName = "Zye Rides";
  static const bool isDemoMode = true;
  static const String languageDefault = "en";
  static final Map<String, AppLanguage> languagesSupported = {
    "en": AppLanguage("English"),
    "kn": AppLanguage("ಕನ್ನಡ"),
    "ta": AppLanguage("தமிழ்"),
    "bn": AppLanguage("বাংলা"),
    "hi": AppLanguage("हिंदी"),
  };

  static const String googleMapsApiKey = 'AIzaSyDzA9_RcfwxQt1QDX5YkN1YT96O1HEucKo';
  // static const String googlePlacesApiKey = 'AIzaSyCZ8OXcBwU0PYgXx_0MPlzqssEskKv4v8o';
}

class AppLanguage {
  final String name;

  // final Map<String, String> values;
  AppLanguage(this.name);
}
