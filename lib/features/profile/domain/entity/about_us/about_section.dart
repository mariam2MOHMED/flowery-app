import 'about_style.dart';



class AboutSection {
  final String sectionKey;
  final String? title;
  final String? singleContent;
  final List<String>? listContent;
  final AboutStyle style;

  const AboutSection({
    required this.sectionKey,
    this.title,
    this.singleContent,
    this.listContent,
    required this.style,
  });
}