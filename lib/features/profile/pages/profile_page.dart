import 'package:iti_flutter_projec/core/constants/imports.dart';
import 'package:iti_flutter_projec/features/places/bloc/place_event.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  void initState() {
    super.initState();
  }

  // Future<List<Place>> getUserBookings() async {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<String, dynamic>?>(
      future: context.read<RegisterBloc>().getUserData(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (!snapshot.hasData || snapshot.data == null) {
          return const Scaffold(
            body: Center(child: Text("No user data found")),
          );
        }

        final userData = snapshot.data!;
        final firstName = userData['firstName'] ?? '';
        final lastName = userData['lastName'] ?? '';
        final phone = userData['phone'] ?? '';
        final email = userData['email'] ?? '';

        return DefaultTabController(
          length: 2,
          child: Scaffold(
            body: NestedScrollView(
              headerSliverBuilder: (context, innerBoxIsScrolled) {
                return [
                  SliverAppBar(
                    expandedHeight: 400,
                    pinned: true,
                    flexibleSpace: FlexibleSpaceBar(
                      background: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          // Cover Photo
                          Container(
                            height: 180,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  AppColors.primaryColor.withOpacity(0.8),
                                  AppColors.secondaryColor.withOpacity(0.6),
                                ],
                              ),
                            ),
                          ),

                          // Profile Info
                          Positioned(
                            top: 120,
                            left: 0,
                            right: 0,
                            child: Column(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.white,
                                      width: 3,
                                    ),
                                  ),
                                  child: CircleAvatar(
                                    radius: 50,
                                    backgroundColor: Colors.grey[200],
                                    backgroundImage: const AssetImage(
                                      "assets/images/profile-image.jpg",
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  "$firstName $lastName",
                                  style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                    color: Color.fromARGB(255, 28, 14, 14),
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.email,
                                      size: 16,
                                      color: const Color.fromARGB(
                                        255,
                                        32,
                                        8,
                                        8,
                                      ).withOpacity(0.8),
                                    ),
                                    const SizedBox(width: 5),
                                    Text(
                                      email,
                                      style: TextStyle(
                                        color: const Color.fromARGB(
                                          255,
                                          91,
                                          42,
                                          42,
                                        ).withOpacity(0.8),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 5),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.phone,
                                      size: 16,
                                      color: const Color.fromARGB(
                                        255,
                                        64,
                                        28,
                                        28,
                                      ).withOpacity(0.8),
                                    ),
                                    const SizedBox(width: 5),
                                    Text(
                                      phone,
                                      style: TextStyle(
                                        color: const Color.fromARGB(
                                          255,
                                          109,
                                          52,
                                          52,
                                        ).withOpacity(0.8),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    bottom: PreferredSize(
                      preferredSize: const Size.fromHeight(50),
                      child: Container(
                        color: Colors.white,
                        child: TabBar(
                          labelColor: AppColors.primaryColor,
                          unselectedLabelColor: Colors.grey,
                          indicatorColor: AppColors.primaryColor,
                          tabs: [
                            Tab(
                              icon: IconButton(
                                icon: const Icon(Icons.bookmark),
                                onPressed: () {
                                  context.read<PlaceBloc>().add(
                                    (LoadBookings()),
                                  );
                                },
                              ),
                              text: "bookings",
                            ),

                            Tab(
                              icon: IconButton(
                                icon: const Icon(Icons.favorite),
                                onPressed: () {
                                  context.read<PlaceBloc>().add(
                                    (LoadFavorites()),
                                  );
                                },
                              ),
                              text: "Favorites",
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ];
              },
              body: TabBarView(
                children: [
                  // Bookings Tab
                  BlocConsumer<PlaceBloc, PlaceState>(
                    listener: (context, state) {},
                    builder: (context, state) {
                      return StreamBuilder<List<Place>>(
                        stream: (state is BookingsStreamLoaded)
                            ? state.bookingsStream
                            : null,
                        builder:
                            (
                              BuildContext context,
                              AsyncSnapshot<List<Place>> snapshot,
                            ) {
                              if (snapshot.connectionState ==
                                  ConnectionState.waiting) {
                                return const Center(
                                  child: CircularProgressIndicator(),
                                );
                              }
                              if (!snapshot.hasData || snapshot.data!.isEmpty) {
                                return const Center(
                                  child: Text("there are no bookings yet"),
                                );
                              }
                              return _buildPlacesList(
                                snapshot.data!,
                                isBooking: true,
                              );
                            },
                      );
                    },
                  ),
                  BlocConsumer<PlaceBloc, PlaceState>(
                    listener: (context, state) {},
                    builder: (context, state) {
                      return StreamBuilder<List<Place>>(
                        stream: (state is FavoritesStreamLoaded)
                            ? state.favoritesStream
                            : null,
                        builder:
                            (
                              BuildContext context,
                              AsyncSnapshot<List<Place>> snapshot,
                            ) {
                              if (snapshot.connectionState ==
                                  ConnectionState.waiting) {
                                return const Center(
                                  child: CircularProgressIndicator(),
                                );
                              }
                              if (!snapshot.hasData || snapshot.data!.isEmpty) {
                                return const Center(
                                  child: Text("there are no favorites yet"),
                                );
                              }
                              return _buildPlacesList(
                                snapshot.data!,
                                isBooking: false,
                              );
                            },
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildPlacesList(List<Place> places, {required bool isBooking}) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: places.length,
      itemBuilder: (context, index) {
        final place = places[index];
        return Card(
          elevation: 2,
          margin: const EdgeInsets.only(bottom: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () {
              Navigator.pushNamed(
                context,
                AppRoutes.places_ditails,
                arguments: place,
              );
            },
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Hotel Image
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      PlaceImage.getImageFromId(place.id),
                      width: 100,
                      height: 100,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 12),

                  // Hotel Details
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          place.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          place.address,
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Icon(Icons.star, color: Colors.amber, size: 16),
                            Text(
                              " ${place.rating.toStringAsFixed(1)}",
                              style: const TextStyle(fontSize: 12),
                            ),
                            const Spacer(),
                            if (isBooking)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.primaryColor.withOpacity(
                                    0.1,
                                  ),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: const Text(
                                  "Booked",
                                  style: TextStyle(
                                    color: AppColors.primaryColor,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
