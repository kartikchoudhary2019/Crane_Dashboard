import 'dart:math';
import '../models/crane.dart';

class MockCraneService {
  static List<Crane> getCranes() {
    return [
      Crane(
        id: 'C01',
        type: 'Crawler Crane',
        imagePath: 'asserts/images/crawler.png',
        capacity: 5,
        currentLoad: 0.68,
        status: 'SAFE',
      ),
      Crane(
        id: 'C02',
        type: 'Telescopic Crane',
        imagePath: 'asserts/images/telscopic.png',
        capacity: 10,
        currentLoad: 7.4,
        status: 'WARNING',
      ),
      Crane(
        id: 'C03',
        type: 'Tower Crane',
        imagePath: 'asserts/images/tower.png',
        capacity: 16,
        currentLoad: 14.2,
        status: 'OVERLOAD',
      ),
      Crane(
        id: 'C04',
        type: 'Pick and Carry Crane',
        imagePath: 'asserts/images/pickandcarrycrane.png',
        capacity: 8,
        currentLoad: 3.5,
        status: 'SAFE',
      ),
    ];
  }

  static void updateLoads(List<Crane> cranes) {
    final random = Random();

    for (var crane in cranes) {
      crane.currentLoad =
          double.parse((random.nextDouble() * crane.capacity).toStringAsFixed(2));

      if (crane.currentLoad < crane.capacity * 0.9) {
        crane.status = 'SAFE';
      } else if (crane.currentLoad < crane.capacity) {
        crane.status = 'WARNING';
      } else {
        crane.status = 'OVERLOAD';
      }
    }
  }
}

