import 'package:flutter/material.dart';

/// One line of choice chips that scrolls sideways when it doesn't fit.
/// A Wrap broke a short list like 0.75x…2.0x into a full row plus one
/// orphan chip on small phones and with large text.
class ChipRow extends StatelessWidget {
  const ChipRow({
    super.key,
    required this.children,
    this.spacing = 8,
    this.alignment = MainAxisAlignment.start,
  });

  final List<Widget> children;
  final double spacing;

  /// Where the chips sit when they all fit.
  final MainAxisAlignment alignment;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, box) => SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: ConstrainedBox(
          constraints: BoxConstraints(minWidth: box.maxWidth),
          child: Row(
            mainAxisAlignment: alignment,
            children: [
              for (var i = 0; i < children.length; i++) ...[
                if (i > 0) SizedBox(width: spacing),
                children[i],
              ],
            ],
          ),
        ),
      ),
    );
  }
}
