import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class SkillsController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  RxList<String> allSkills = <String>[].obs; // skills from Firestore
  RxList<String> selectedSkills = <String>[].obs;
  String get selectedSkillsText => selectedSkills.join(', ');


  @override
  void onInit() {
    super.onInit();
    fetchSkills();
  }

  /// Fetch all skills from Firestore safely
  void fetchSkills() async {
    try {
      final snapshot = await _firestore.collection('skills').get();

      // Use document ID as skill name
      final skills = snapshot.docs
          .map((doc) => doc.id.trim())
          .where((skill) => skill.isNotEmpty)
          .toList();

      allSkills.assignAll(skills);
      print('✅ Loaded skills: $skills');
    } catch (e) {
      print('Error fetching skills: $e');
    }
  }

  /// Add a new skill to Firestore and select it locally
  Future<void> addCustomSkill(String skill) async {
    if (skill.isEmpty) return;

    final normalizedSkill = skill.trim().toUpperCase();

    try {
      final exists = allSkills.any((s) => s.toUpperCase() == normalizedSkill);
      if (exists) {
        print('Skill "$skill" already exists!');
        return;
      }

      await _firestore.collection('skills').doc(skill.trim()).set({
        'skillName_lowercase': normalizedSkill,
      });

      // Update locally
      allSkills.add(skill.trim());
      selectedSkills.add(skill.trim());

      print('✅ Added new skill: $skill');
    } catch (e) {
      print('Error adding custom skill: $e');
    }
  }

  /// Toggle skill selection
  void toggleSkillSelection(String skill) {
    if (selectedSkills.contains(skill)) {
      selectedSkills.remove(skill);
    } else {
      selectedSkills.add(skill);
    }
  }
}
