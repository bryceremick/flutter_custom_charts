part of flutter_custom_charts;

class XYChart extends StatelessWidget {
  const XYChart({
    super.key,
    required this.primaryAxisController,
    this.padding = EdgeInsets.zero,
    this.fill = Colors.transparent,
    this.printPerformance = false,
  });
  final PrimaryAxisController primaryAxisController;
  final EdgeInsets padding;
  final Color fill;
  final bool printPerformance;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: GestureDetector(
          onTapDown: (details) => primaryAxisController._onTapDown(details),
          onHorizontalDragUpdate: (details) {
            // TODO - this is not necessary, do this check in the controller
            if (primaryAxisController.implicitPrimaryAxisDataRange != null) {
              primaryAxisController._onDragUpdate(
                details,
                implicitDatasetRange:
                    primaryAxisController.implicitPrimaryAxisDataRange!,
              );
            }
          },
          onVerticalDragUpdate: (details) {
            // TODO - this is not necessary, do this check in the controller
            if (primaryAxisController.implicitPrimaryAxisDataRange != null) {
              primaryAxisController._onDragUpdate(
                details,
                implicitDatasetRange:
                    primaryAxisController.implicitPrimaryAxisDataRange!,
              );
            }
          },
          child: ClipRect(
            child: CustomPaint(
              painter: ChartCanvas(
                printPerformance: printPerformance,
                primaryAxisController: primaryAxisController,
                padding: padding,
                fill: fill,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
