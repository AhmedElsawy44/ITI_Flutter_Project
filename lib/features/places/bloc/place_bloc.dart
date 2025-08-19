import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iti_flutter_projec/features/places/bloc/place_event.dart';
import 'package:iti_flutter_projec/features/places/bloc/place_state.dart';
import 'package:iti_flutter_projec/features/places/model/model.dart';
import 'package:iti_flutter_projec/features/places/model/repository.dart';

class PlaceBloc extends Bloc<PlaceEvent, PlaceState> {
  final PlaceRepository placeRepository;

  PlaceBloc({required this.placeRepository}) : super(PlaceInitial()) {
    on<LoadPlaces>(_onLoadPlaces);
    on<AddToFavorites>(_onAddToFavorites);
    on<RemoveFromFavorites>(_onRemoveFromFavorites);
    on<BookPlace>(_onBookPlace);
    on<RemoveFromBookings>(_onRemoveFromBookings);
    on<LoadFavorites>(_onLoadFavorites);
    on<LoadBookings>(_onLoadBookings);
  }

  void _onLoadPlaces(LoadPlaces event, Emitter<PlaceState> emit) {
    emit(PlaceLoading());
    try {
      final placesStream = placeRepository.getPlaces();
      emit(PlacesStreamLoaded(placesStream: placesStream));
    } catch (e) {
      emit(PlaceError(e.toString()));
    }
  }

  Future<void> _onAddToFavorites(
    AddToFavorites event,
    Emitter<PlaceState> emit,
  ) async {
    try {
      // هنا تحتاج إلى معرفة userId، يمكنك تمريره في event أو الحصول عليه من Authentication
      final userId = 'current_user_id'; // استبدل هذا بآلية الحصول على userId
      await placeRepository.addToFavorites(userId, event.place.id);
      // لا نحتاج إلى emit حالة جديدة لأن الـ Stream سيتحدد تلقائياً
    } catch (e) {
      emit(PlaceError(e.toString()));
    }
  }

  Future<void> _onRemoveFromFavorites(
    RemoveFromFavorites event,
    Emitter<PlaceState> emit,
  ) async {
    try {
      final userId = 'current_user_id'; // استبدل هذا بآلية الحصول على userId
      await placeRepository.removeFromFavorites(userId, event.place.id);
    } catch (e) {
      emit(PlaceError(e.toString()));
    }
  }

  Future<void> _onBookPlace(BookPlace event, Emitter<PlaceState> emit) async {
    try {
      // هنا تحتاج إلى تنفيذ منطق الحجز
      // هذا مثال افتراضي - عدل حسب هيكل قاعدة البيانات الخاص بك
      final userId = 'current_user_id';
      await FirebaseFirestore.instance
          .collection('users')
          .doc(userId)
          .collection('bookings')
          .doc(event.place.id)
          .set({
            'placeId': event.place.id,
            'bookedAt': DateTime.now(),
            'placeData': event.place.toFirestore(),
          });
    } catch (e) {
      emit(PlaceError(e.toString()));
    }
  }

  Future<void> _onRemoveFromBookings(
    RemoveFromBookings event,
    Emitter<PlaceState> emit,
  ) async {
    try {
      final userId = 'current_user_id';
      await FirebaseFirestore.instance
          .collection('users')
          .doc(userId)
          .collection('bookings')
          .doc(event.place.id)
          .delete();
    } catch (e) {
      emit(PlaceError(e.toString()));
    }
  }

  void _onLoadFavorites(LoadFavorites event, Emitter<PlaceState> emit) {
    try {
      final userId = 'current_user_id';
      final favoritesStream = placeRepository.getUserFavorites(userId);
      emit(FavoritesStreamLoaded(favoritesStream: favoritesStream));
    } catch (e) {
      emit(PlaceError(e.toString()));
    }
  }

  void _onLoadBookings(LoadBookings event, Emitter<PlaceState> emit) {
    try {
      // هذا مثال - تحتاج إلى إنشاء دالة getBookings في Repository
      final userId = 'current_user_id';
      final bookingsStream = FirebaseFirestore.instance
          .collection('users')
          .doc(userId)
          .collection('bookings')
          .snapshots()
          .asyncMap((snapshot) async {
            List<Place> bookings = [];
            for (var doc in snapshot.docs) {
              try {
                final placeData =
                    doc.data()['placeData'] as Map<String, dynamic>? ??
                    doc.data();
                final place = Place.fromFirestore(placeData, doc.id);
                bookings.add(place);
              } catch (e) {
                print('Error fetching booking place: $e');
              }
            }
            return bookings;
          });

      emit(BookingsStreamLoaded(bookingsStream: bookingsStream));
    } catch (e) {
      emit(PlaceError(e.toString()));
    }
  }
}
