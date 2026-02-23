import 'package:bloc/bloc.dart';
import 'package:clean_mate/domain/models/favourites_model.dart';
import 'package:clean_mate/presentation/favourites/bloc/favourites_event.dart';
import 'package:clean_mate/presentation/favourites/bloc/favourites_state.dart';
import 'package:clean_mate/repository/favourites_repo.dart';

class FavouritesBloc extends Bloc<FavouritesEvent, FavouritesState> {
  final FavouritesRepository _favouritesRepository;
  FavouritesBloc(this._favouritesRepository) : super(const FavouritesState()) {
    on<FetchFavourites>(_onFetchFavourites);
    on<ToggleFavourite>(_onToggleFavourite);
    on<AddFavourites>(_onAddFavourites);
    on<RemoveFavourites>(_onRemoveFavourites);
  }

  void _onFetchFavourites(
    FetchFavourites event,
    Emitter<FavouritesState> emit,
  ) async {
    emit(state.copyWith(status: FavouritesStatus.loading));
    try {
      final favourites = await _favouritesRepository.getFavourites();
      emit(
        state.copyWith(
          status: FavouritesStatus.success,
          favourites: favourites,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(status: FavouritesStatus.failure, error: e.toString()),
      );
    }
  }

  void _onToggleFavourite(
    ToggleFavourite event,
    Emitter<FavouritesState> emit,
  ) async {
    final List<FavouritesModel> currentFavourites = List.from(state.favourites);
    final index = currentFavourites.indexWhere(
      (f) => f.serviceId == event.favourites.serviceId,
    );

    String? existingId;
    if (index != -1) {
      existingId = currentFavourites[index].id;
      currentFavourites.removeAt(index);
    } else {
      currentFavourites.add(event.favourites);
    }

    // Optimistic Update
    emit(
      state.copyWith(
        favourites: currentFavourites,
        status: FavouritesStatus.success,
      ),
    );

    try {
      if (index != -1) {
        // Correctly use the ID of the document stored in Firestore
        await _favouritesRepository.removeFavourites(existingId!);
      } else {
        await _favouritesRepository.addFavourites(event.favourites);
      }
    } catch (e) {
      // Revert to server state on error
      final favourites = await _favouritesRepository.getFavourites();
      emit(
        state.copyWith(
          status: FavouritesStatus.failure,
          error: e.toString(),
          favourites: favourites,
        ),
      );
    }
  }

  void _onAddFavourites(
    AddFavourites event,
    Emitter<FavouritesState> emit,
  ) async {
    emit(state.copyWith(status: FavouritesStatus.loading));
    try {
      await _favouritesRepository.addFavourites(event.favourites);
      final favourites = await _favouritesRepository.getFavourites();
      emit(
        state.copyWith(
          status: FavouritesStatus.success,
          favourites: favourites,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(status: FavouritesStatus.failure, error: e.toString()),
      );
    }
  }

  void _onRemoveFavourites(
    RemoveFavourites event,
    Emitter<FavouritesState> emit,
  ) async {
    emit(state.copyWith(status: FavouritesStatus.loading));
    try {
      await _favouritesRepository.removeFavourites(event.id);
      final favourites = await _favouritesRepository.getFavourites();
      emit(
        state.copyWith(
          status: FavouritesStatus.success,
          favourites: favourites,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(status: FavouritesStatus.failure, error: e.toString()),
      );
    }
  }
}
