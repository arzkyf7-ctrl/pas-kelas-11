import 'package:flutter/material.dart';

class SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool bold;
  
  const SummaryRow({
    super.key,
    required this.label,
    required this.value,
    this.bold = false
});
  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontSize: bold?18:15,
      fontWeight: bold?FontWeight.bold:FontWeight.normal
    );
    return Padding(
        padding: EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(label, style: style), Text(value, style: style)],
      )
    );
  }
}
