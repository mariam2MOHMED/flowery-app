import 'package:flowerecommeric/features/profile/domain/repo/profile_repo.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/result/result.dart';
import '../entity/about_us/about_section.dart';

@injectable
class GetAboutUsUseCase {
  final ProfileRepo _profileRepo;
  const GetAboutUsUseCase(this._profileRepo);
  Future<Result<List<AboutSection>>> getAboutSections(String languageCode) async {
    return await _profileRepo.getAboutSections(languageCode);
  }
}