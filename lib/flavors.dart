enum Flavor {
  development,
  staging,
  production,
}

class F {
  static late final Flavor appFlavor;

  static String get name => appFlavor.name;

  static String get title {
    switch (appFlavor) {
      case Flavor.development:
        return 'Plandar Dev';
      case Flavor.staging:
        return 'Plandar Staging';
      case Flavor.production:
        return 'Plandar';
    }
  }

}
