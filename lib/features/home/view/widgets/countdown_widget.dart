import 'package:flutter/material.dart';
import 'package:india_israel_hack_app/features/home/viewmodel/countdown_viewmodel.dart';
import 'package:provider/provider.dart';
import 'package:india_israel_hack_app/core/theme/app_pallete.dart';

class CountdownWidget extends StatelessWidget {
  const CountdownWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CountdownViewModel>(
      builder: (context, countdownVM, child) {
        final countdown = countdownVM.countdownModel;
        final screenWidth = MediaQuery.of(context).size.width;
        
        // Calculate responsive sizing
        final availableWidth = screenWidth - 32; // Account for padding
        final unitWidth = (availableWidth - 36) / 4; // 4 units with 3 gaps of 12px
        final maxUnitWidth = 78.0; // Maximum width
        final minUnitWidth = 60.0; // Minimum width
        final finalUnitWidth = unitWidth.clamp(minUnitWidth, maxUnitWidth);
        final spacing = (availableWidth - (finalUnitWidth * 4)) / 3;

        if (countdown.isExpired) {
          return Text(
            'The event has started!',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          );
        }

        return Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildTimeUnit(context, countdown.days.toString().padLeft(2, '0'), 'Days', 0, AppPallete.darkGradient1, AppPallete.darkGradient2, finalUnitWidth),
              SizedBox(width: spacing),
              _buildTimeUnit(context, countdown.hours.toString().padLeft(2, '0'), 'Hours', 1, AppPallete.darkGradient1, AppPallete.darkGradient2, finalUnitWidth),
              SizedBox(width: spacing),
              _buildTimeUnit(context, countdown.minutes.toString().padLeft(2, '0'), 'Minutes', 2, AppPallete.darkGradient1, AppPallete.darkGradient2, finalUnitWidth),
              SizedBox(width: spacing),
              _buildTimeUnit(context, countdown.seconds.toString().padLeft(2, '0'), 'Seconds', 3, AppPallete.darkGradient1, AppPallete.darkGradient2, finalUnitWidth),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTimeUnit(
    BuildContext context,
    String value,
    String label,
    int index,
    Color gradient1,
    Color gradient2,
    double width,
  ) {
    final gradientDirections = [
      {'begin': Alignment(0.00, 0.50), 'end': Alignment(4.62, 0.50)},
      {'begin': Alignment(-1.20, 0.50), 'end': Alignment(3.41, 0.50)},
      {'begin': Alignment(-2.41, 0.50), 'end': Alignment(2.20, 0.50)},
      {'begin': Alignment(-3.61, 0.50), 'end': Alignment(1.00, 0.50)},
    ];

    return Column(
      children: [
        Container(
          width: width,
          height: 56,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: ShapeDecoration(
            gradient: LinearGradient(
              begin: gradientDirections[index]['begin']!,
              end: gradientDirections[index]['end']!,
              colors: [gradient1, gradient2],
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Center(
            child: Text(
              value,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'JakartaSans',
                    color: AppPallete.whiteColor,
                  ),
            ),
          ),
        ),
        const SizedBox(height: 4),
        SizedBox(
          width: width,
          child: Center(
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    fontFamily: 'JakartaSans',
                  ),
            ),
          ),
        ),
      ],
    );
  }
}
