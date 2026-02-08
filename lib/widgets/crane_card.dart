import 'package:flutter/material.dart';
import '../models/crane.dart';

class CraneCard extends StatelessWidget {
  final Crane crane;
  final VoidCallback onTap;

  const CraneCard({
    Key? key,
    required this.crane,
    required this.onTap,
  }) : super(key: key);

  Color getStatusColor() {
    switch (crane.status) {
      case 'SAFE':
        return Colors.green;
      case 'WARNING':
        return Colors.orange;
      default:
        return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final surface = theme.colorScheme.surface;
    final onSurface = theme.colorScheme.onSurface;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: LinearGradient(
            colors: [
              theme.cardColor,
              surface,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: getStatusColor().withOpacity(0.3),
              blurRadius: 18,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      crane.imagePath,
                      height: 220,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      crane.type,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: onSurface.withOpacity(0.8),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${crane.currentLoad.toStringAsFixed(2)} T',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: getStatusColor(),
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              LinearProgressIndicator(
                value: crane.currentLoad / crane.capacity,
                color: getStatusColor(),
                backgroundColor: onSurface.withOpacity(0.12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
