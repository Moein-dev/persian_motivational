import 'package:persian_motivational/core/models/data_state.dart';
import 'package:persian_motivational/features/main/domain/entities/motivation_entity.dart';
import 'package:persian_motivational/features/main/domain/repositories/main_repository.dart';

class GetMotivationsusecase {
  final MainRepository repository;

  GetMotivationsusecase({required this.repository});

  Future<DataState<MotivationEntity>> call() async {
    return await repository.getMotivations();
  }
}
