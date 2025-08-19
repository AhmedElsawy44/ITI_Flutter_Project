import 'package:iti_flutter_projec/core/constants/imports.dart';
import 'package:iti_flutter_projec/features/places/bloc/place_event.dart';

class PlaceDetailsScreen extends StatelessWidget {
  final Place place;

  const PlaceDetailsScreen({super.key, required this.place});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(place.name)),
      body: SingleChildScrollView(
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
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // صورة الفندق الكبيرة
                Container(
                  height: 250,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: Image.asset(
                        PlaceImage.getImageFromId(place.id),
                      ).image,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                // تفاصيل الفندق
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // العنوان والتقييم
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              place.name,
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Chip(
                            backgroundColor: Colors.amber.withOpacity(0.2),
                            label: Row(
                              children: [
                                const Icon(
                                  Icons.star,
                                  color: Colors.amber,
                                  size: 16,
                                ),
                                const SizedBox(width: 4),
                                Text(place.rating.toStringAsFixed(1)),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      // العنوان
                      Row(
                        children: [
                          Icon(Icons.location_on, color: Colors.grey, size: 16),
                          const SizedBox(width: 4),
                          Text(
                            place.address,
                            style: TextStyle(color: Colors.grey[600]),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      // السعر
                      Text(
                        '\$${place.pricePerNight.toStringAsFixed(2)} per night',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                      const SizedBox(height: 16),
                      // النجوم
                      Row(
                        children: List.generate(
                          5,
                          (index) => Icon(
                            index < place.stars
                                ? Icons.star
                                : Icons.star_border,
                            color: Colors.amber,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      // الوصف
                      const Text(
                        'Description',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(place.description),
                      const SizedBox(height: 16),
                      // معلومات الاتصال
                      const Text(
                        'Contact Information',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      _buildContactInfo(Icons.phone, place.phone),
                      if (place.email != null)
                        _buildContactInfo(Icons.email, place.email!),
                      if (place.website != null)
                        _buildContactInfo(Icons.language, place.website!),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),

      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // زرار الفيفورت
          FloatingActionButton(
            heroTag: "favBtn", // لازم heroTag مختلف لو في أكتر من FAB
            onPressed: () {
              context.read<PlaceBloc>().add(AddToFavorites(place));
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('${place.name} added to favorites')),
              );
            },
            child: const Icon(Icons.favorite_border),
          ),
          const SizedBox(width: 12),
          // زرار البوكينج
          FloatingActionButton(
            heroTag: "bookBtn",
            onPressed: () {
              context.read<PlaceBloc>().add(BookPlace(place));
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('${place.name} has been booked')),
              );
            },
            child: const Icon(Icons.bookmark_added_outlined),
          ),
        ],
      ),
    );
  }

  Widget _buildContactInfo(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Icon(icon, size: 16, color: Colors.grey),
          const SizedBox(width: 8),
          Text(text),
        ],
      ),
    );
  }
}
