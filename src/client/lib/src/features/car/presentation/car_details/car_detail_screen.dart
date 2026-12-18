import 'package:car_rent_client/src/features/car/presentation/favorites/favorite_button.dart';
import 'package:car_rent_client/src/utils/car_labels.dart';
import 'package:car_rent_client/src/features/car/data/remote/car_service.dart';
import 'package:car_rent_client/src/features/car/presentation/car_details/car_feature_card.dart';
// import 'package:car_rent_client/src/features/car/presentation/car_details/car_location_map.dart';
import 'package:car_rent_client/src/features/car/presentation/car_details/car_photo_carousel.dart';
import 'package:car_rent_client/src/features/car/presentation/car_details/car_reviews_card.dart';
import 'package:car_rent_client/src/features/car/presentation/car_details/rental_plan_tile.dart';
import 'package:car_rent_client/src/theme/theme.dart';
import 'package:car_rent_client/src/features/car/domain/car.dart';
import 'package:car_rent_client/src/features/car/domain/photo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class CarDetailScreen extends ConsumerWidget {
  const CarDetailScreen({super.key, required this.carId});

  final String carId;

  List<Photo> _photosOf(Car car) {
    final photos = car.photos.where((p) => !p.principale).toList();
    return photos.isEmpty ? car.photos : photos;
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 24, bottom: 12),
      child: Text(
        title,
        style: AppFonts.title(
          color: context.colors.textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _buildInfoRow(BuildContext context, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: AppFonts.body(
              color: context.colors.textSecondary,
              fontSize: 14,
            ),
          ),
          Text(
            value,
            style: AppFonts.body(
              color: context.colors.textPrimary,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  void _showConditions(BuildContext context, Car car) {
    final conditions = car.conditions;

    showModalBottomSheet(
      backgroundColor: context.colors.surfaceLow,
      context: context,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionTitle(context, 'Rental conditions'),
              _buildInfoRow(
                context,
                'Minimum age',
                '${conditions.ageMinimum} years',
              ),
              _buildInfoRow(
                context,
                'Licence held for',
                '${conditions.anneesPermisMinimum} year(s)',
              ),
              _buildInfoRow(
                context,
                'Max km / day',
                '${conditions.kilometrageMaxParJour} km',
              ),
              _buildInfoRow(
                context,
                'Driving abroad',
                conditions.conduiteEtrangerAutorisee
                    ? 'Allowed'
                    : 'Not allowed',
              ),
              _buildInfoRow(
                context,
                'Pets',
                conditions.animauxAutorises ? 'Allowed' : 'Not allowed',
              ),
              _buildInfoRow(
                context,
                'Smoking',
                conditions.fumeurAutorise ? 'Allowed' : 'Not allowed',
              ),
              _buildInfoRow(
                context,
                'Deposit',
                '${car.tarifs.devise} ${car.tarifs.caution}',
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final carsListValue = ref.watch(carsListFutureProvider);

    return carsListValue.when(
      data: (cars) =>
          _buildDetail(context, cars.firstWhere((car) => car.id == carId)),
      error: (error, stackTrace) => Scaffold(
        backgroundColor: context.colors.background,
        body: Center(child: Text(error.toString())),
      ),
      loading: () => Scaffold(
        backgroundColor: context.colors.background,
        body: Center(child: CircularProgressIndicator()),
      ),
    );
  }

  Widget _buildDetail(BuildContext context, Car car) {
    final caracteristiques = car.caracteristiques;
    final tarifs = car.tarifs;

    return Scaffold(
      backgroundColor: context.colors.background,
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          Stack(
            children: [
              CarPhotoCarousel(photos: _photosOf(car)),
              Positioned(
                top: MediaQuery.of(context).padding.top + 8,
                left: 16,
                child: Container(
                  decoration: BoxDecoration(
                    color: context.colors.surface,
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    onPressed: () => context.pop(),
                    icon: Icon(
                      Icons.chevron_left,
                      color: context.colors.textPrimary,
                    ),
                  ),
                ),
              ),
              Positioned(
                top: MediaQuery.of(context).padding.top + 8,
                right: 16,
                child: FavoriteButton(carId: car.id, size: 22),
              ),
            ],
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${car.marque} ${car.modele}',
                        style: AppFonts.title(
                          color: context.colors.textPrimary,
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: '${tarifs.devise} ${tarifs.jour}',
                            style: AppFonts.title(
                              color: context.colors.textPrimary,
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          TextSpan(
                            text: '/day',
                            style: AppFonts.body(
                              color: context.colors.textSecondary,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Text(
                  '${car.annee} Model',
                  style: AppFonts.body(
                    color: context.colors.textSecondary,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 12),

                GestureDetector(
                  onTap: () => _showConditions(context, car),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: context.colors.accentSoft,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.info_outline,
                          size: 18,
                          color: context.colors.textPrimary,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Check rental conditions before using the car',
                            style: AppFonts.body(
                              color: context.colors.textPrimary,
                              fontSize: 13,
                            ),
                          ),
                        ),
                        Icon(
                          Icons.chevron_right,
                          size: 18,
                          color: context.colors.textPrimary,
                        ),
                      ],
                    ),
                  ),
                ),

                _buildSectionTitle(context, 'Car Features'),
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 2.8,
                  children: [
                    CarFeatureCard(
                      icon: Icons.event_seat_outlined,
                      label: 'Capacity',
                      value: '${caracteristiques.places} Seats',
                    ),
                    CarFeatureCard(
                      icon: Icons.speed_outlined,
                      label: 'Engine Out',
                      value: '${caracteristiques.puissanceCh} HP',
                    ),
                    CarFeatureCard(
                      icon: Icons.local_gas_station_outlined,
                      label: 'Fuel',
                      value: carLabel(caracteristiques.carburant),
                    ),
                    CarFeatureCard(
                      icon: Icons.settings_outlined,
                      label: 'Gearbox',
                      value: carLabel(caracteristiques.transmission),
                    ),
                    CarFeatureCard(
                      icon: Icons.water_drop_outlined,
                      label: 'Consumption',
                      value: '${caracteristiques.consommationMixte} L/100',
                    ),
                    CarFeatureCard(
                      icon: Icons.luggage_outlined,
                      label: 'Trunk',
                      value: '${caracteristiques.coffreLitres} L',
                    ),
                  ],
                ),

                _buildSectionTitle(context, 'Rental Plan'),
                RentalPlanTile(
                  title: 'Daily Plan',
                  price: '${tarifs.devise} ${tarifs.jour}/day',
                ),
                const SizedBox(height: 10),
                RentalPlanTile(
                  title: 'Weekly Plan',
                  price: '${tarifs.devise} ${tarifs.semaine}/week',
                ),
                const SizedBox(height: 10),
                RentalPlanTile(
                  title: 'Monthly Plan',
                  price: '${tarifs.devise} ${tarifs.mois}/month',
                ),

                // _buildSectionTitle(context, 'Location'),
                // CarLocationMap(carId: car.id, localisation: car.localisation),
                _buildSectionTitle(context, 'Reviews'),
                CarReviewsCard(
                  note: car.note,
                  nombreLocations: car.nombreLocations,
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: FilledButton(
            onPressed: () {},
            style: FilledButton.styleFrom(
              backgroundColor: context.colors.accent,
              foregroundColor: context.colors.onAccent,
              minimumSize: const Size.fromHeight(52),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: Text(
              'Book Now',
              style: AppFonts.title(fontSize: 16, fontWeight: FontWeight.w700),
            ),
          ),
        ),
      ),
    );
  }
}
