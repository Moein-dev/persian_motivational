import 'package:persian_motivational/core/models/data_state.dart';
import 'package:persian_motivational/core/models/error_model.dart';
import 'package:persian_motivational/features/main/data/dataSource/main_local_provider.dart';
import 'package:persian_motivational/features/main/data/models/motivation_model.dart';
import 'package:persian_motivational/features/main/domain/entities/motivation_entity.dart';
import 'package:persian_motivational/features/main/domain/repositories/main_repository.dart';

class MainRepositoryImpl extends MainRepository {
  final MainLocalProvider localProvider;

  MainRepositoryImpl({required this.localProvider});

  @override
  Future<DataState<MotivationEntity>> getMotivations() async {
    try {
      Map<String, dynamic> data = await localProvider.getMotivations();
      return DataSuccess(
        data: MotivationModel.fromJson(
          data,
        ),
      );
    } catch (e) {
      return DataFailed(
        error: ErrorModel(
          status: "Failed",
          message: e.toString(),
        ),
      );
    }
  }
}
