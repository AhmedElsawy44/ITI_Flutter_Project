import 'package:iti_flutter_projec/features/places/model/model.dart';

abstract class PlaceEvent {}

class LoadPlaces extends PlaceEvent {}

class AddToFavorites extends PlaceEvent {
  final Place place;
  AddToFavorites(this.place);
}

class BookPlace extends PlaceEvent {
  final Place place;
  BookPlace(this.place);
}

class RemoveFromFavorites extends PlaceEvent {
  final Place place;
  RemoveFromFavorites(this.place);
}

class PlaceDetails extends PlaceEvent {
  final Place place;
  PlaceDetails(this.place);
}

class RemoveFromBookings extends PlaceEvent {
  final Place place;
  RemoveFromBookings(this.place);
}

class LoadBookings extends PlaceEvent {}

class LoadFavorites extends PlaceEvent {}
