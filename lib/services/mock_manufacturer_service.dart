import '../models/crane_manufacturer.dart';

/// Returns brochure-style manufacturer entries for a given crane type.
/// Uses existing crane-type images as placeholders; you can add real brochure
/// images under asserts/images/brochures/ and point brochureImagePath there.
class MockManufacturerService {
  static const String _basePath = 'asserts/images';

  static List<CraneManufacturer> getManufacturersForCraneType(String craneType) {
    switch (craneType) {
      case 'Crawler Crane':
        return _crawlerCraneManufacturers;
      case 'Telescopic Crane':
        return _telescopicCraneManufacturers;
      case 'Tower Crane':
        return _towerCraneManufacturers;
      case 'Pick and Carry Crane':
        return _pickAndCarryCraneManufacturers;
      default:
        return [];
    }
  }

  static final List<CraneManufacturer> _crawlerCraneManufacturers = [
    CraneManufacturer(
      id: 'crawler-1',
      companyName: 'Liebherr',
      brochureImagePath: '$_basePath/crawler.png',
      modelName: 'LR 11000',
      websiteUrl: 'https://www.liebherr.com',
    ),
    CraneManufacturer(
      id: 'crawler-2',
      companyName: 'Tadano',
      brochureImagePath: '$_basePath/crawler.png',
      modelName: 'CC 2800',
      websiteUrl: 'https://www.tadano.com',
    ),
    CraneManufacturer(
      id: 'crawler-3',
      companyName: 'Sany',
      brochureImagePath: '$_basePath/crawler.png',
      modelName: 'SCC series',
      websiteUrl: 'https://www.sanygroup.com',
    ),
    CraneManufacturer(
      id: 'crawler-4',
      companyName: 'Manitowoc',
      brochureImagePath: '$_basePath/crawler.png',
      modelName: 'MLC series',
      websiteUrl: 'https://www.manitowoc.com',
    ),
    CraneManufacturer(
      id: 'crawler-5',
      companyName: 'XCMG',
      brochureImagePath: '$_basePath/crawler.png',
      modelName: 'XGC series',
      websiteUrl: 'https://www.xcmg.com',
    ),
  ];

  static final List<CraneManufacturer> _telescopicCraneManufacturers = [
    CraneManufacturer(
      id: 'telescopic-1',
      companyName: 'Liebherr',
      brochureImagePath: '$_basePath/telscopic.png',
      modelName: 'LTM series',
      websiteUrl: 'https://www.liebherr.com',
    ),
    CraneManufacturer(
      id: 'telescopic-2',
      companyName: 'Tadano',
      brochureImagePath: '$_basePath/telscopic.png',
      modelName: 'AC series',
      websiteUrl: 'https://www.tadano.com',
    ),
    CraneManufacturer(
      id: 'telescopic-3',
      companyName: 'Terex',
      brochureImagePath: '$_basePath/telscopic.png',
      modelName: 'AC series',
      websiteUrl: 'https://www.terex.com',
    ),
    CraneManufacturer(
      id: 'telescopic-4',
      companyName: 'Grove',
      brochureImagePath: '$_basePath/telscopic.png',
      modelName: 'GMK series',
      websiteUrl: 'https://www.groveworldwide.com',
    ),
    CraneManufacturer(
      id: 'telescopic-5',
      companyName: 'Sany',
      brochureImagePath: '$_basePath/telscopic.png',
      modelName: 'SAC series',
      websiteUrl: 'https://www.sanygroup.com',
    ),
  ];

  static final List<CraneManufacturer> _towerCraneManufacturers = [
    CraneManufacturer(
      id: 'tower-1',
      companyName: 'Liebherr',
      brochureImagePath: '$_basePath/tower.png',
      modelName: 'EC-B series',
      websiteUrl: 'https://www.liebherr.com',
    ),
    CraneManufacturer(
      id: 'tower-2',
      companyName: 'Potain',
      brochureImagePath: '$_basePath/tower.png',
      modelName: 'MDT series',
      websiteUrl: 'https://www.potain.com',
    ),
    CraneManufacturer(
      id: 'tower-3',
      companyName: 'Terex',
      brochureImagePath: '$_basePath/tower.png',
      modelName: 'CTL series',
      websiteUrl: 'https://www.terex.com',
    ),
    CraneManufacturer(
      id: 'tower-4',
      companyName: 'Zoomlion',
      brochureImagePath: '$_basePath/tower.png',
      modelName: 'TC series',
      websiteUrl: 'https://en.zoomlion.com',
    ),
    CraneManufacturer(
      id: 'tower-5',
      companyName: 'Sany',
      brochureImagePath: '$_basePath/tower.png',
      modelName: 'STC series',
      websiteUrl: 'https://www.sanygroup.com',
    ),
  ];

  static final List<CraneManufacturer> _pickAndCarryCraneManufacturers = [
    CraneManufacturer(
      id: 'pac-1',
      companyName: 'Tadano',
      brochureImagePath: '$_basePath/pickandcarrycrane.png',
      modelName: 'PC series',
      websiteUrl: 'https://www.tadano.com',
    ),
    CraneManufacturer(
      id: 'pac-2',
      companyName: 'Niederhoff',
      brochureImagePath: '$_basePath/pickandcarrycrane.png',
      modelName: 'Pick and Carry',
      websiteUrl: 'https://www.niederhoff.com',
    ),
    CraneManufacturer(
      id: 'pac-3',
      companyName: 'Sany',
      brochureImagePath: '$_basePath/pickandcarrycrane.png',
      modelName: 'SAC series',
      websiteUrl: 'https://www.sanygroup.com',
    ),
    CraneManufacturer(
      id: 'pac-4',
      companyName: 'TIL',
      brochureImagePath: '$_basePath/pickandcarrycrane.png',
      modelName: 'P&C series',
      websiteUrl: 'https://www.til.in',
    ),
    CraneManufacturer(
      id: 'pac-5',
      companyName: 'Electro Hydraulic',
      brochureImagePath: '$_basePath/pickandcarrycrane.png',
      modelName: 'EHC series',
      websiteUrl: 'https://www.electrohydraulic.in',
    ),
  ];
}
