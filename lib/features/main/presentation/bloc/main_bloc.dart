import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:persian_motivational/config/enums/enums.dart';
import 'package:persian_motivational/core/models/data_state.dart';
import 'package:persian_motivational/core/models/event_status.dart';
import 'package:persian_motivational/features/main/domain/entities/motivation_entity.dart';
import 'package:persian_motivational/features/main/domain/usecases/get_motivations_usecase.dart';
import 'package:persian_motivational/features/main/presentation/models/motivation_ui_model.dart';

part 'main_event.dart';
part 'main_state.dart';

class MainBloc extends Bloc<MainEvent, MainState> {
  final GetMotivationsusecase motivationsusecase;

  MainBloc({
    required this.motivationsusecase,
  }) : super(
          MainState(
            motivations: EventInitial(),
          ),
        ) {
    on<GetMotivationsEvent>((event, emit) async {
      emit(
        state.copyWith(
          newMotivations: const EventLoading(),
        ),
      );

      DataState<MotivationEntity> result = await motivationsusecase();
      if (result is DataSuccess) {
        List<MotivationUIModel> motivations = [];
        motivations.addAll(
          List.from(
            result.data!.comments!.map(
              (e) => MotivationUIModel(
                type: MotivationType.comment,
                text: e,
              ),
            ),
          ),
        );
        motivations.addAll(
          List.from(
            result.data!.ideas!.map(
              (e) => MotivationUIModel(
                type: MotivationType.idea,
                text: e,
              ),
            ),
          ),
        );
        motivations.addAll(
          List.from(
            result.data!.questions!.map(
              (e) => MotivationUIModel(
                type: MotivationType.question,
                text: e,
              ),
            ),
          ),
        );
        motivations.addAll(
          List.from(
            result.data!.steps!.map(
              (e) => MotivationUIModel(
                type: MotivationType.step,
                text: e.text!,
                duration: e.duration,
              ),
            ),
          ),
        );
        motivations.addAll(
          List.from(
            result.data!.daily!.map(
              (e) => MotivationUIModel(
                type: MotivationType.step,
                text: e.text!,
                duration: e.duration,
              ),
            ),
          ),
        );

        return emit(
          state.copyWith(
            newMotivations: EventCompleted(
              motivations,
            ),
          ),
        );
      } else {
        return emit(
            state.copyWith(newMotivations: EventError(message: result.error!)));
      }
    });
  }
}
