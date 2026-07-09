import 'package:flutter/material.dart';
import '../models/dashboard_models.dart';
import '../theme/app_theme.dart';

class CreatorsCard extends StatelessWidget {
  const CreatorsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(AppRadii.card),
        border: Border.all(color: AppColors.borderGrey),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Top Creators',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16, color: AppColors.textDark)),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                  flex: 3,
                  child: Text('Name', style: TextStyle(fontSize: 11, color: AppColors.textGrey))),
              Expanded(
                  flex: 2,
                  child: Text('Artworks', style: TextStyle(fontSize: 11, color: AppColors.textGrey))),
              Expanded(
                  flex: 2,
                  child: Text('Rating', style: TextStyle(fontSize: 11, color: AppColors.textGrey))),
            ],
          ),
          const SizedBox(height: 12),
          ...sampleCreators.map((c) => Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Row(
              children: [
                Expanded(
                  flex: 3,
                  child: Row(
                    children: [
                      const CircleAvatar(
                        radius: 12,
                        backgroundColor: Color(0xFFE9E4FF),
                        child: Icon(Icons.person, size: 14, color: AppColors.primaryPurple),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(c.name,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                                fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textDark)),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text('${c.artworks}',
                      style: TextStyle(fontSize: 12, color: AppColors.textGrey)),
                ),
                Expanded(
                  flex: 2,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: c.ratingPercent,
                      minHeight: 6,
                      backgroundColor: AppColors.bg,
                      valueColor: const AlwaysStoppedAnimation(AppColors.primaryPurple),
                    ),
                  ),
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }
}