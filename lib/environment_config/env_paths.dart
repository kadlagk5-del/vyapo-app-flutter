import '../core/annotations/do_not_modify_without_approval.dart';

@DoNotModifyWithoutApproval(
  message: 'This code was reviewed by Senior Developer Vaibhav. Any changes require his explicit approval.'
)
class EnvPaths{
  static const String pathDev = 'assets/env/.env_environment_dev';
  static const String pathQa = 'assets/env/.env_environment_qa';
  static const String pathProd = 'assets/env/.env_environment_prod';
}