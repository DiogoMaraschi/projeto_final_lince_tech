import 'package:dartz/dartz.dart';

import '../order_failure.dart';
import '../repository.dart';

class MakeOrderDeliveredUsacase {
  final OrderRepository _repository;

  MakeOrderDeliveredUsacase({required this._repository});

  Future<Either<OrderDeliveryFailure, int>> call(int id) async{
    return _repository.makeOrderDelivered(id);
  }
}