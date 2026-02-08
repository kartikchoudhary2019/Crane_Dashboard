import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/crane.dart';
import '../models/crane_manufacturer.dart';
import '../services/mock_manufacturer_service.dart';

class CraneDetailScreen extends StatelessWidget {
  final Crane crane;

  const CraneDetailScreen({
    Key? key,
    required this.crane,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final manufacturers =
        MockManufacturerService.getManufacturersForCraneType(crane.type);

    return Scaffold(
      appBar: AppBar(
        title: Text(crane.type),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text(
              'Manufacturers & brochures',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurface.withOpacity(0.8),
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: manufacturers.length,
              itemBuilder: (context, index) {
                return _ManufacturerBrochureCard(
                  manufacturer: manufacturers[index],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ManufacturerBrochureCard extends StatelessWidget {
  final CraneManufacturer manufacturer;

  const _ManufacturerBrochureCard({
    required this.manufacturer,
  });

  Future<void> _openWebsite(BuildContext context, String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not open $url')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasWebsite = manufacturer.websiteUrl != null &&
        (manufacturer.websiteUrl!.trim().isNotEmpty);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: Theme.of(context).cardColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: hasWebsite
            ? () => _openWebsite(context, manufacturer.websiteUrl!)
            : null,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  manufacturer.brochureImagePath,
                  width: 120,
                  height: 100,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    width: 120,
                    height: 100,
                    color: Theme.of(context).colorScheme.onSurface.withOpacity(0.12),
                    child: Icon(
                      Icons.image_not_supported,
                      color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            manufacturer.companyName,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).colorScheme.onSurface,
                            ),
                          ),
                        ),
                        if (hasWebsite)
                          Icon(
                            Icons.open_in_new,
                            size: 18,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                      ],
                    ),
                    if (manufacturer.modelName != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        manufacturer.modelName!,
                        style: TextStyle(
                          fontSize: 14,
                          color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                        ),
                      ),
                    ],
                    if (hasWebsite) ...[
                      const SizedBox(height: 4),
                      Text(
                        'Tap to open website',
                        style: TextStyle(
                          fontSize: 12,
                          color: Theme.of(context).colorScheme.primary.withOpacity(0.9),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
