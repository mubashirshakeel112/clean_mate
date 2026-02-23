import 'package:clean_mate/domain/models/favourites_model.dart';
import 'package:clean_mate/services/favourites_service.dart';

class FavouritesRepository extends FavouritesService {
  final FavouritesServiceImpl _favouritesServiceImpl = FavouritesServiceImpl();
  @override
  Future<bool> addFavourites(FavouritesModel favourites) async {
    return await _favouritesServiceImpl.addFavourites(favourites);
  }

  @override
  Future<List<FavouritesModel>> getFavourites() async {
    return await _favouritesServiceImpl.getFavourites();
  }

  @override
  Future<bool> removeFavourites(String id) async {
    return await _favouritesServiceImpl.removeFavourites(id);
  }
}
