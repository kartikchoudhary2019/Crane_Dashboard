/// Represents a crane manufacturer with brochure info for a given crane type.
class CraneManufacturer {
  final String id;
  final String companyName;
  final String brochureImagePath;
  final String? modelName;
  /// Company website URL; when set, tapping the card opens it in the browser.
  final String? websiteUrl;

  CraneManufacturer({
    required this.id,
    required this.companyName,
    required this.brochureImagePath,
    this.modelName,
    this.websiteUrl,
  });
}
