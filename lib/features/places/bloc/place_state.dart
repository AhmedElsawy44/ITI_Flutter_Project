import 'package:iti_flutter_projec/features/places/model/model.dart';

abstract class PlaceState {}

class PlaceInitial extends PlaceState {}

class PlaceLoading extends PlaceState {}

class PlaceLoaded extends PlaceState {
  final List<Place> places;
  PlaceLoaded(this.places);
}

class PlacesStreamLoaded extends PlaceState {
  final Stream<List<Place>> placesStream;
  PlacesStreamLoaded({required this.placesStream});
}

class FavoritesLoaded extends PlaceState {
  final List<Place> favorites;
  FavoritesLoaded(this.favorites);
}

class FavoritesStreamLoaded extends PlaceState {
  final Stream<List<Place>> favoritesStream;
  FavoritesStreamLoaded({required this.favoritesStream});
}

class BookingsLoaded extends PlaceState {
  final List<Place> bookings;
  BookingsLoaded(this.bookings);
}

class BookingsStreamLoaded extends PlaceState {
  final Stream<List<Place>> bookingsStream;
  BookingsStreamLoaded({required this.bookingsStream});
}

class PlaceError extends PlaceState {
  final String message;
  PlaceError(this.message);
}

class OperationSuccess extends PlaceState {
  final String message;
  OperationSuccess(this.message);
}
