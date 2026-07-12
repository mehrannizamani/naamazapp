/// Named route constants. Navigation in this app is shallow and mostly
/// linear, so plain Navigator.push/pushReplacement with MaterialPageRoute is
/// used directly in most places; these constants are kept for the handful
/// of spots that benefit from a named reference.
class RouteNames {
  RouteNames._();

  static const String familyPortal = '/';
  static const String pinEntry = '/pin-entry';
  static const String prayerZone = '/prayer-zone';
  static const String qazaManager = '/qaza-manager';
  static const String adminPanel = '/admin';
}
