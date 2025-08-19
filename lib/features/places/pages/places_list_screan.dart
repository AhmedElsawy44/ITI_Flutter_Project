import 'package:iti_flutter_projec/core/constants/imports.dart';
import 'package:iti_flutter_projec/features/places/model/repository.dart';
import 'package:iti_flutter_projec/features/places/bloc/place_event.dart';

class PlacesListScreen extends StatelessWidget {
  const PlacesListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          PlaceBloc(placeRepository: PlaceRepository())..add(LoadPlaces()),
      child: BlocConsumer<PlaceBloc, PlaceState>(
        listener: (context, state) {
          if (state is PlaceError) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }

          if (state is OperationSuccess) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(
              title: const Text('Places List'),
              actions: [
                IconButton(
                  icon: const Icon(Icons.favorite),
                  onPressed: () {
                    // الانتقال إلى شاشة المفضلة
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.bookmark),
                  onPressed: () {
                    context.read<PlaceBloc>().add(LoadBookings());
                  },
                ),
              ],
            ),
            body: _buildBody(context, state),
          );
        },
      ),
    );
  }

  Widget _buildBody(BuildContext context, PlaceState state) {
    if (state is PlaceLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state is PlaceError) {
      return Center(child: Text('Error: ${state.message}'));
    }

    if (state is PlacesStreamLoaded) {
      return StreamBuilder<List<Place>>(
        stream: state.placesStream,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No places available'));
          }

          final places = snapshot.data!;
          return _buildPlacesList(context, places);
        },
      );
    }

    if (state is PlaceLoaded) {
      return _buildPlacesList(context, state.places);
    }

    return const Center(child: Text('No places available'));
  }

  Widget _buildPlacesList(BuildContext context, List<Place> places) {
    return ListView.builder(
      itemCount: places.length,
      itemBuilder: (context, index) {
        final place = places[index];

        return ListTile(
          leading: Image.asset(
            PlaceImage.getImageFromId(place.id),
            width: 50,
            height: 50,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return const Icon(Icons.error, color: Colors.red);
            },
          ),
          title: Text(place.name),
          subtitle: Text(place.address),
          trailing: Text('\$${place.pricePerNight}'),
          onTap: () {
            final placeBloc = context.read<PlaceBloc>();
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => BlocProvider.value(
                  value: placeBloc,
                  child: PlaceDetailsScreen(place: place),
                ),
              ),
            );
          },

          onLongPress: () {
            // إضافة إلى المفضلة
            context.read<PlaceBloc>().add(AddToFavorites(place));
          },
        );
      },
    );
  }
}
