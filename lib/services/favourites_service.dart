import 'package:clean_mate/domain/models/favourites_model.dart';
import 'package:clean_mate/utilities/current_user_id.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

abstract class FavouritesService {
  Future<List<FavouritesModel>> getFavourites();
  Future<bool> addFavourites(FavouritesModel favourites);
  Future<bool> removeFavourites(String id);
}

class FavouritesServiceImpl implements FavouritesService {
  @override
  Future<List<FavouritesModel>> getFavourites() async {
    try {
      final response = await FirebaseFirestore.instance
          .collection('users')
          .doc(CURRENT_USER_ID)
          .collection('favourites')
          .get();
      if (response.docs.isNotEmpty) {
        return response.docs
            .map((doc) => FavouritesModel.fromJson(doc.data()))
            .toList();
      } else {
        return [];
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  @override
  Future<bool> addFavourites(FavouritesModel favourites) async {
    try {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(CURRENT_USER_ID)
          .collection('favourites')
          .doc(favourites.id)
          .set(favourites.toJson());
      return true;
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  @override
  Future<bool> removeFavourites(String id) async {
    try {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(CURRENT_USER_ID)
          .collection('favourites')
          .doc(id)
          .delete();
      return true;
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
