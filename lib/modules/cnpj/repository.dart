import './datasources/cnpj_api_datasource.dart';
import './models/cnpj_model.dart';

/// Defines how company details are loaded by CNPJ.
abstract class CnpjRepository {
  /// Loads company details for the given CNPJ.
  Future<CnpjModel> getCnpj(String cnpj);
}

/// Loads company details from the CNPJ data source.
class CnpjRepositoryImpl implements CnpjRepository {
  /// The data source used to look up company details.
  final CnpjApiDatasource dataSource;

  /// Creates a CNPJ repository with its data source.
  CnpjRepositoryImpl({required this.dataSource});

  @override
  Future<CnpjModel> getCnpj(String cnpj) async {
    return await dataSource.getCnpj(cnpj);
  }
}
