import 'package:clean_mate/domain/models/favourites_model.dart';
import 'package:equatable/equatable.dart';

enum FavouritesStatus { initial, loading, success, failure }

class FavouritesState extends Equatable {
  final FavouritesStatus status;
  final List<FavouritesModel> favourites;
  final bool isFavourite;
  final String error;

  const FavouritesState({
    this.status = FavouritesStatus.initial,
    this.favourites = const [],
    this.isFavourite = false,
    this.error = '',
  });

  FavouritesState copyWith({
    FavouritesStatus? status,
    List<FavouritesModel>? favourites,
    bool? isFavourite,
    String? error,
  }) {
    return FavouritesState(
      status: status ?? this.status,
      favourites: favourites ?? this.favourites,
      isFavourite: isFavourite ?? this.isFavourite,
      error: error ?? this.error,
    );
  }

  @override
  List<Object> get props => [status, favourites, isFavourite, error];
}
