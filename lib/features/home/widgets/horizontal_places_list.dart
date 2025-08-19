import 'package:iti_flutter_projec/core/constants/imports.dart';

class HorizontalPlacesList extends StatelessWidget {
  const HorizontalPlacesList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PlaceBloc, PlaceState>(
      builder: (context, state) {
        if (state is PlacesStreamLoaded) {
          return SizedBox(
            height: 250,
            child: StreamBuilder<List<Place>>(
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
                return ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: places.length,
                  itemBuilder: (context, index) {
                    final place = places[index];
                    return SizedBox(
                      width: 200,
                      child: PlacesCard(place: place),
                    );
                  },
                );
              },
            ),
          );
        }

        if (state is PlaceLoaded) {
          return SizedBox(
            height: 200,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: state.places.length,
              itemBuilder: (context, index) {
                final place = state.places[index];
                return SizedBox(width: 250, child: PlacesCard(place: place));
              },
            ),
          );
        }

        return const SizedBox(
          height: 200,
          child: Center(child: CircularProgressIndicator()),
        );
      },
    );
  }
}
