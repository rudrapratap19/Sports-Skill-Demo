import 'package:flutter/material.dart';
import '../models/skill.dart';
import 'skill_card.dart';

class SkillCarousel extends StatelessWidget {
  final List<Skill> skills;

  const SkillCarousel({super.key, required this.skills});
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 2),
        itemCount: skills.length,
        separatorBuilder: (_, __) => const SizedBox(width: 16),
        itemBuilder: (context, index) => SkillCard(skill: skills[index]),
      ),
    );
  }
}
