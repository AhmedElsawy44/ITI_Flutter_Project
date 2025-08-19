import 'package:iti_flutter_projec/core/constants/imports.dart';
import 'package:iti_flutter_projec/widgets/custom_bottom_sheet.dart';

class HomeAppBar extends StatelessWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 200,
      shadowColor: const Color(0xFF000000),
      actionsIconTheme: const IconThemeData(color: Colors.white),
      floating: true,
      snap: true,
      stretch: true,
      centerTitle: true,
      automaticallyImplyLeading: false,
      titleSpacing: 10,
      iconTheme: const IconThemeData(color: Colors.white),
      leading: Container(
        margin: const EdgeInsets.only(left: 10),
        child: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {
            CustomBottomSheet(
              title: 'Menu',
              items: [],
            ).showCustomModalBottomSheet(context);
          },
        ),
      ),
      backgroundColor: AppColors.primaryColor,
      pinned: true,
      flexibleSpace: const FlexibleSpaceBar(
        background: Image(
          image: AssetImage('assets/images/background_image.jpg'),
          fit: BoxFit.cover,
        ),
        title: Text("Home"),
      ),
    );
  }
}
