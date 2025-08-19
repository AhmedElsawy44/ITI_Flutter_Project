import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iti_flutter_projec/core/constants/imports.dart';
import 'package:iti_flutter_projec/features/home/widgets/home_app_bar.dart';
import 'package:iti_flutter_projec/features/home/widgets/horizontal_places_list.dart';
import 'package:iti_flutter_projec/features/home/widgets/places_grid.dart';
import 'package:iti_flutter_projec/features/home/widgets/popular_places_title.dart';
import 'package:iti_flutter_projec/features/home/widgets/search_bar_section.dart';
import 'package:iti_flutter_projec/features/places/bloc/place_bloc.dart';
import 'package:iti_flutter_projec/features/places/bloc/place_event.dart';
import 'package:iti_flutter_projec/features/places/bloc/place_state.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    // تحميل الأماكن عند بدء التشغيل
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PlaceBloc>().add(LoadPlaces());
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<PlaceBloc, PlaceState>(
        builder: (context, state) {
          if (state is PlaceError) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message)));
            });
          }

          return CustomScrollView(
            controller: _scrollController,
            slivers: [
              const HomeAppBar(),
              const SearchBarSection(),
              SliverToBoxAdapter(child: HorizontalPlacesList()),
              const PopularPlacesTitle(),
              const PlacesGrid(),
            ],
          );
        },
      ),
    );
  }
}
