import 'package:persian_motivational/core/models/data_state.dart';
import 'package:persian_motivational/features/main/domain/entities/motivation_entity.dart';

abstract class MainRepository {
  Future<DataState<MotivationEntity>> getMotivations();
}
