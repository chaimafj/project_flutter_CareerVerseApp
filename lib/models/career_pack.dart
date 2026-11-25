import 'career.dart';
import 'course.dart';

class CareerPack {
  const CareerPack({
    required this.career,
    required this.interests,
    required this.contentFr,
    required this.contentAr,
    required this.coursesEn,
    required this.coursesFr,
    required this.coursesAr,
    required this.courseExamples,
  });

  final Career career;

  final List<String> interests;

  final Map<String, String> contentFr;
  final Map<String, String> contentAr;

  final Map<String, Course> coursesEn;
  final Map<String, Course> coursesFr;
  final Map<String, Course> coursesAr;

  final Map<String, List<String?>> courseExamples;
}
