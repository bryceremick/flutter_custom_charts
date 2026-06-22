part of flutter_custom_charts;

class Range {
  Range({required this.min, required this.max});
  double min;
  double max;

  Range inverted() {
    return Range(min: max, max: min);
  }

  bool isWithin(Range range) {
    return min >= range.min && max <= range.max;
  }

  bool contains(double value) {
    return value >= min && value <= max;
  }

  double difference() {
    return (max - min).abs();
  }

  double midpoint() {
    return (min + max) / 2;
  }

  Range? intersect(Range other) {
    final newMin = math.max(min, other.min);
    final newMax = math.min(max, other.max);
    return newMin <= newMax ? Range(min: newMin, max: newMax) : null;
  }

  List<double> generateSteps(int numSteps) {
    return List.generate(
        numSteps, (i) => min + (max - min) / (numSteps - 1) * i);
  }

  Range copyWith({double? min, double? max}) {
    return Range(min: min ?? this.min, max: max ?? this.max);
  }

  @override
  String toString() {
    return 'Range(min: $min, max: $max)';
  }
}
