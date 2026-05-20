import '../../../api/model/reset_password/reset_password_request.dart';

sealed class ChangePasswordIntent{
  const ChangePasswordIntent();
}
final class IsTypingPasswordIntent implements ChangePasswordIntent{

  const IsTypingPasswordIntent();
}
final class ChangePasswordSubmitFormIntent implements ChangePasswordIntent{

  const ChangePasswordSubmitFormIntent();
}
final class ToggleCurrentPasswordVisibilityIntent  extends ChangePasswordIntent{
  const ToggleCurrentPasswordVisibilityIntent();
}

final class ToggleNewPasswordVisibilityIntent  extends ChangePasswordIntent{
  const ToggleNewPasswordVisibilityIntent();
}
final class ToggleNewConfirmPasswordVisibilityIntent
    extends ChangePasswordIntent{
  const ToggleNewConfirmPasswordVisibilityIntent();
}
final class ValidateModeIntent  extends ChangePasswordIntent{
  const ValidateModeIntent();
}