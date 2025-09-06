import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/user_profile.dart';
import '../../domain/usecases/get_user_profile.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetUserProfile getUserProfile;

  HomeBloc({
    required this.getUserProfile,
  }) : super(HomeInitial()) {
    on<LoadUserProfile>(_onLoadUserProfile);
  }

  Future<void> _onLoadUserProfile(
    LoadUserProfile event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeLoading());
    try {
      final userProfile = await getUserProfile();
      emit(HomeLoaded(userProfile));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }
}
