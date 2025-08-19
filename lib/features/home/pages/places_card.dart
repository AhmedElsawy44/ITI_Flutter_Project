import 'package:flutter/material.dart';
import 'package:iti_flutter_projec/core/constants/imports.dart';
import 'package:iti_flutter_projec/features/places/model/model.dart';
import 'package:iti_flutter_projec/features/places/place_image.dart';

class PlacesCard extends StatelessWidget {
  final Place place;
  final VoidCallback? onTap;
  final bool showFavoriteButton;
  final bool isFavorite;
  final VoidCallback? onFavoritePressed;

  const PlacesCard({
    super.key,
    required this.place,
    this.onTap,
    this.showFavoriteButton = false,
    this.isFavorite = false,
    this.onFavoritePressed,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.all(8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // صورة المكان
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(12),
                ),
                child: Image.asset(
                  PlaceImage.getImageFromId(place.id),
                  height: 120,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 120,
                      color: Colors.grey[300],
                      child: const Icon(
                        Icons.error,
                        color: Colors.red,
                        size: 40,
                      ),
                    );
                  },
                ),
              ),

              // تفاصيل المكان
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // اسم المكان
                    Text(
                      place.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),

                    const SizedBox(height: 4),

                    // العنوان
                    Text(
                      place.address,
                      style: TextStyle(color: Colors.grey[600], fontSize: 12),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),

                    const SizedBox(height: 8),

                    // التقييم والسعر
                    Row(
                      children: [
                        // النجوم
                        Row(
                          children: List.generate(
                            5,
                            (index) => Icon(
                              index < place.stars
                                  ? Icons.star
                                  : Icons.star_border,
                              color: Colors.amber,
                              size: 16,
                            ),
                          ),
                        ),

                        const SizedBox(width: 4),

                        // التقييم
                        Text(
                          place.rating.toStringAsFixed(1),
                          style: const TextStyle(fontSize: 12),
                        ),

                        const Spacer(),

                        // السعر
                        Text(
                          '\$${place.pricePerNight.toStringAsFixed(0)}',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryColor,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          // زر المفضلة (إذا كان مفعل)
          if (showFavoriteButton)
            Positioned(
              top: 8,
              right: 8,
              child: IconButton(
                icon: Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: isFavorite ? Colors.red : Colors.white,
                  size: 24,
                ),
                onPressed: onFavoritePressed,
              ),
            ),
        ],
      ),
    );
  }
}
