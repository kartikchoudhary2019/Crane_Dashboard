class Crane {
  final String id;
  final String type;
  final String imagePath;
  final double capacity;
  double currentLoad;
  String status;

  Crane({
    required this.id,
    required this.type,
    required this.imagePath,
    required this.capacity,
    required this.currentLoad,
    required this.status,
  });
}
