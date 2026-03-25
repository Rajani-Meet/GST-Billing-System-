import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class GstBadge extends StatelessWidget {
  final double rate;
  const GstBadge({super.key, required this.rate});

  @override
  Widget build(BuildContext context) {
    final color = AppColors.getGstColor(rate);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        border: Border.all(color: color),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text('${rate.toStringAsFixed(0)}% GST', 
        style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.bold),
      ),
    );
  }
}
