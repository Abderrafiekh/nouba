class NoubaAssets {
  NoubaAssets._();

  static const heroSalon = 'assets/images/hero-salon.png';
  static const casaStreet = 'assets/images/casa-street.png';
  static const zellige = 'assets/images/pattern-zellige.png';
  static const grain = 'assets/textures/paper_grain.png';
  static const coupe = 'assets/images/service-coupe.png';
  static const color = 'assets/images/service-color.png';
  static const brushing = 'assets/images/service-brushing.png';
  static const hammam = 'assets/images/service-hammam.png';
  static const facial = 'assets/images/service-facial.png';

  static String forService(String id) {
    return switch (id) {
      'coupe' => coupe,
      'color' => color,
      'brushing' => brushing,
      'hammam' => hammam,
      'soin' => facial,
      _ => heroSalon,
    };
  }
}
