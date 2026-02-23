import 'package:clean_mate/domain/models/favourites_model.dart';
import 'package:equatable/equatable.dart';

abstract class FavouritesEvent extends Equatable {
  const FavouritesEvent();

  @override
  List<Object> get props => [];
}

class FetchFavourites extends FavouritesEvent {}

class AddFavourites extends FavouritesEvent {
  final FavouritesModel favourites;
  const AddFavourites({required this.favourites});
  @override
  List<Object> get props => [favourites];
}

class RemoveFavourites extends FavouritesEvent {
  final String id;
  const RemoveFavourites({required this.id});
  @override
  List<Object> get props => [id];
}

class ToggleFavourite extends FavouritesEvent {
  final FavouritesModel favourites;
  const ToggleFavourite({required this.favourites});
  @override
  List<Object> get props => [favourites];
}
