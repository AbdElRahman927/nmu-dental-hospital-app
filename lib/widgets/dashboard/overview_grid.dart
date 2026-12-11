import 'package:flutter/material.dart';

import 'package:dentist_hospital_system/theme/app_colors.dart';

/// One tile of a dashboard's "overview": an icon, a big number and a label.
/// Tapping it opens [destination] when one is given.
class OverviewStat {
  const OverviewStat({
    required this.image,
    required this.title,
    required this.value,
    this.destination,
  });

  final String image;
  final String title;
  final String value;
  final WidgetBuilder? destination;
}

/// The dashboard overview: stat tiles two per row, sized the same on every
/// screen width.
class OverviewGrid extends StatelessWidget {
  const OverviewGrid({super.key, required this.stats});

  final List<OverviewStat> stats;

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.45,
      children: [for (final stat in stats) _OverviewTile(stat: stat)],
    );
  }
}

class _OverviewTile extends StatelessWidget {
  const _OverviewTile({required this.stat});

  final OverviewStat stat;

  @override
  Widget build(BuildContext context) {
    final destination = stat.destination;

    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap:
            destination == null
                ? null
                : () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: destination),
                ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Image.asset(
                      stat.image,
                      width: 26,
                      height: 26,
                      color: AppColors.primary,
                    ),
                  ),
                  const Spacer(),
                  if (destination != null)
                    Icon(Icons.chevron_right, color: Colors.grey[400]),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    stat.value,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    stat.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
