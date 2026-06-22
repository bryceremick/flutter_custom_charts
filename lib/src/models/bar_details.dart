part of flutter_custom_charts;

class ChartIcon {
  ChartIcon({
    required this.icon,
    required this.size,
    required this.color,
  });

  final IconData icon;
  final double size;
  final Color color;

  ChartIcon copyWith({
    IconData? icon,
    double? size,
    Color? color,
  }) {
    return ChartIcon(
      icon: icon ?? this.icon,
      size: size ?? this.size,
      color: color ?? this.color,
    );
  }
}

// TODO - use this class for all labels/text throughout the library
class ChartText {
  ChartText({
    required this.text,
    required this.style,
  });

  final String text;
  final TextStyle style;

  ChartText copyWith({
    String? text,
    TextStyle? style,
  }) {
    return ChartText(
      text: text ?? this.text,
      style: style ?? this.style,
    );
  }
}

class BarDetails {
  BarDetails({
    this.icon,
    this.text,
  });

  final ChartText? text;
  final ChartIcon? icon;

  BarDetails copyWith({
    ChartText? text,
    ChartIcon? icon,
  }) {
    return BarDetails(
      text: text ?? this.text,
      icon: icon ?? this.icon,
    );
  }
}

class BarDetailsSpacing {
  const BarDetailsSpacing({
    this.spaceAbove,
    this.spaceBelow,
  });
  final double? spaceAbove;
  final double? spaceBelow;
}
