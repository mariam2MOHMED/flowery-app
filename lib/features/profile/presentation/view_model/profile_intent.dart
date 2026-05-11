sealed class ProfileIntent{
  const ProfileIntent();
}
final class GetProfileUserIntent implements ProfileIntent{
  const GetProfileUserIntent();
}
final class GetAboutUsSectionIntent implements ProfileIntent{
 final String languageCode;
  const GetAboutUsSectionIntent(this.languageCode);
}