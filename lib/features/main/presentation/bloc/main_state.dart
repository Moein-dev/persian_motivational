part of 'main_bloc.dart';

class MainState extends Equatable {
  final EventStatus<List<MotivationUIModel>> motivations;

  const MainState({required this.motivations});

  MainState copyWith({
    EventStatus<List<MotivationUIModel>>? newMotivations,
  }) {
    return MainState(
      motivations: newMotivations ?? motivations,
    );
  }

  @override
  List<Object?> get props => [
    motivations,
  ];
}
