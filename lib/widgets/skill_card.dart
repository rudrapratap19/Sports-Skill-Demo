import 'package:flutter/material.dart';
import '../models/skill.dart';
import '../models/imageurlconversion.dart'; 

class SkillCard extends StatelessWidget {
  final Skill skill;
  const SkillCard({super.key, required this.skill});

  @override
  Widget build(BuildContext context) {
    bool isBase64 = skill.image.startsWith('data:image');
    Widget imageWidget = isBase64
        ? buildSkillImage(skill.image)
        : Image.network(
            skill.image,
            height: 70,
            width: 70,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              height: 70,
              width: 70,
              color: Colors.grey[200],
              child: Icon(Icons.image_not_supported, color: Colors.grey),
            ),
          );
    return Container(
      width: 120,
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 3),
          ),
        ],
        border: Border.all(color: Colors.blue.shade100, width: 1.2),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: SizedBox(
              height: 70,
              width: 70,
              child: imageWidget,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            skill.name,
            style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.blue[700]),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
