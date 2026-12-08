/// One record of the feeding schedule of the cat.
class FeedingSchedule {
  /// Creates a record.
  const FeedingSchedule({
    required this.id,
    required this.title,
    required this.time,
    required this.grams,
  });

  /// Unique identifier of the record.
  final String id;

  /// Name of the feeding, for example "Сніданок".
  final String title;

  /// Time of the feeding in the format HH:mm.
  final String time;

  /// Size of the portion in grams.
  final int grams;
}
