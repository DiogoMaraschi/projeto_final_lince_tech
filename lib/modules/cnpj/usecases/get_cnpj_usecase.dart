import '../../../core/utils/digits_only.dart';
import '../models/cnpj_model.dart';
import '../repository.dart';

/// Looks up company details by CNPJ.
class GetCnpjUsecase {
  /// The service used to look up company details.
  final CnpjRepository repository;

  /// Creates this use case with its lookup service.
  GetCnpjUsecase({required this.repository});

  /// Removes formatting from the CNPJ and looks up the company.
  Future<CnpjModel> call(String cnpj) async {
    final onlyDigitsCnpj = digitsOnly(cnpj);
    return await repository.getCnpj(onlyDigitsCnpj);
  }
}
