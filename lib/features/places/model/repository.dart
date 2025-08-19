import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:iti_flutter_projec/features/places/model/model.dart';

class PlaceRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // الحصول على جميع الأماكن
  Stream<List<Place>> getPlaces() {
    return _firestore.collection('places').snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return Place.fromFirestore(doc.data(), doc.id);
      }).toList();
    });
  }

  // الحصول على مكان محدد بواسطة ID
  Future<Place> getPlaceById(String id) async {
    final doc = await _firestore.collection('places').doc(id).get();
    if (doc.exists) {
      return Place.fromFirestore(doc.data()!, doc.id);
    } else {
      throw Exception('Place not found');
    }
  }

  // الحصول على أماكن مفضلة للمستخدم
  Stream<List<Place>> getUserFavorites(String userId) {
    return _firestore
        .collection('users')
        .doc(userId)
        .collection('favorites')
        .snapshots()
        .asyncMap((snapshot) async {
          List<Place> favorites = [];
          for (var doc in snapshot.docs) {
            try {
              final place = await getPlaceById(doc.id);
              favorites.add(place);
            } catch (e) {
              print('Error fetching favorite place: $e');
            }
          }
          return favorites;
        });
  }

  // إضافة مكان إلى المفضلة
  Future<void> addToFavorites(String userId, String placeId) async {
    await _firestore
        .collection('users')
        .doc(userId)
        .collection('favorites')
        .doc(placeId)
        .set({'addedAt': DateTime.now()});
  }

  // إزالة مكان من المفضلة
  Future<void> removeFromFavorites(String userId, String placeId) async {
    await _firestore
        .collection('users')
        .doc(userId)
        .collection('favorites')
        .doc(placeId)
        .delete();
  }
}
