import 'package:flutter/material.dart';
import 'package:india_israel_hack_app/features/problems/model/problem_statement.dart';
import 'package:india_israel_hack_app/core/theme/app_pallete.dart';

class ProblemStatementTile extends StatelessWidget {
  final ProblemStatement problem;
  final VoidCallback onTap;
  const ProblemStatementTile({super.key, required this.problem, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? AppPallete.textDark : AppPallete.textLight;
    final borderColor = isDark ? AppPallete.borderColor : Colors.black12;
    final gradient1 = isDark ? AppPallete.darkGradient1 : AppPallete.darkGradient1;
    final gradient2 = isDark ? AppPallete.darkGradient2 : AppPallete.darkGradient2;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.transparent,
        border: Border.all(color: borderColor),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        problem.title,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontFamily: 'JakartaSans',
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                          color: textColor,
                        ),
                      ),
                    ),
                    AnimatedRotation(
                      turns: problem.isExpanded ? 0.5 : 0.0,
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                      child: Icon(
                        Icons.expand_more,
                        color: textColor,
                      ),
                    ),
                  ],
                ),
                AnimatedSize(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  child: problem.isExpanded
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 12),
                            ShaderMask(
                              shaderCallback: (Rect bounds) {
                                return LinearGradient(
                                  colors: [gradient1, gradient2],
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                ).createShader(Rect.fromLTWH(0, 0, bounds.width, bounds.height));
                              },
                              child: Text(
                                problem.subtitle,
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  fontFamily: 'JakartaSans',
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              problem.description,
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                fontFamily: 'JakartaSans',
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: textColor,
                              ),
                            ),
                          ],
                        )
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
} 