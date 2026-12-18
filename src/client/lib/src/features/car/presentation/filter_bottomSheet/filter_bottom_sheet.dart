import 'package:car_rent_client/src/constants/app_sizes.dart';
import 'package:car_rent_client/src/theme/theme.dart';
import 'package:car_rent_client/src/features/car/presentation/filter_bottomSheet/seating_widget.dart';
import 'package:car_rent_client/src/features/car/presentation/filter_bottomSheet/car_filter_provider.dart';
import 'package:car_rent_client/src/features/car/presentation/filter_bottomSheet/fuel_widget.dart';
import 'package:car_rent_client/src/features/car/presentation/filter_bottomSheet/location_widget.dart';
import 'package:car_rent_client/src/features/car/presentation/filter_bottomSheet/price_range_widget.dart';
import 'package:car_rent_client/src/features/car/presentation/filter_bottomSheet/rental_time_widget.dart';
import 'package:car_rent_client/src/features/car/presentation/filter_bottomSheet/stars_widget.dart';
import 'package:car_rent_client/src/features/car/presentation/filter_bottomSheet/type_cars_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

class FilterBottomsheet extends ConsumerWidget {
  const FilterBottomsheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return RawMaterialButton(
      splashColor: context.colors.accentSoft,
      onPressed: () {
        ref
            .read(draftFilterProvider.notifier)
            .replaceWith(ref.read(carFilterProvider));
        showModalBottomSheet(
          backgroundColor: context.colors.surfaceLow,
          context: context,
          isScrollControlled: true,
          builder: (context) {
            final mediaQuery = MediaQuery.of(context);
            return Padding(
              padding: EdgeInsets.only(bottom: mediaQuery.viewInsets.bottom),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: mediaQuery.size.height * 0.56,
                ),
                child: SingleChildScrollView(
                  child: Container(
                    margin: const EdgeInsets.only(
                      top: 10,
                      left: 20,
                      right: 20,
                      bottom: 10,
                    ),
                    width: double.infinity,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const SizedBox(height: 10),
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            Align(
                              alignment: Alignment.centerLeft,
                              child: IconButton(
                                hoverColor: Colors.transparent,
                                splashColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                icon: Icon(
                                  Icons.clear,
                                  color: context.colors.textPrimary,
                                  size: 20,
                                ),
                                onPressed: () => Navigator.pop(context),
                              ),
                            ),
                            Text(
                              'Filters',
                              style: GoogleFonts.manrope(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                color: context.colors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 20,
                          child: Divider(
                            color: context.colors.borderSubtle,
                            thickness: 1,
                          ),
                        ),
                        gapH8,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              'Types of Cars',
                              style: GoogleFonts.manrope(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: context.colors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                        gapH8,
                        const CarTypeToggle(),
                        gapH16,
                        SizedBox(
                          height: 20,
                          child: Divider(
                            color: context.colors.borderSubtle,
                            thickness: 1,
                          ),
                        ),
                        gapH8,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              'Price range',
                              style: GoogleFonts.manrope(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: context.colors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                        const RangeSelector(),
                        gapH16,
                        SizedBox(
                          height: 20,
                          child: Divider(
                            color: context.colors.borderSubtle,
                            thickness: 1,
                          ),
                        ),
                        gapH8,
                        const RentalTimeWidget(),
                        gapH28,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Pick up and Drop Date',
                              style: GoogleFonts.manrope(
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: context.colors.textPrimary,
                              ),
                            ),
                            const DatePicker(),
                          ],
                        ),
                        gapH28,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              'Car location',
                              style: GoogleFonts.manrope(
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: context.colors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                        gapH16,
                        const Row(children: [LocationWidget()]),
                        gapH16,
                        SizedBox(
                          height: 20,
                          child: Divider(
                            color: context.colors.borderSubtle,
                            thickness: 1,
                          ),
                        ),
                        gapH16,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              'Rating',
                              style: GoogleFonts.manrope(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: context.colors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                        gapH8,
                        Consumer(
                          builder: (context, ref, _) {
                            final rating = ref
                                .watch(draftFilterProvider)
                                .minRating;
                            return Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Choose the minimum rate',
                                  style: GoogleFonts.manrope(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: context.colors.textPrimary,
                                  ),
                                ),
                                StarRatingWidget(
                                  rating: rating,
                                  onRatingChanged: (r) => ref
                                      .read(draftFilterProvider.notifier)
                                      .setMinRating(r),
                                ),
                              ],
                            );
                          },
                        ),
                        gapH28,
                        const SeatingWidget(),
                        gapH28,
                        const FuelWidget(),
                        gapH28,
                        SizedBox(
                          height: 20,
                          child: Divider(
                            color: context.colors.borderSubtle,
                            thickness: 1,
                          ),
                        ),
                        gapH8,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            TextButton(
                              onPressed: () => ref
                                  .read(draftFilterProvider.notifier)
                                  .clearAll(),
                              style: TextButton.styleFrom(
                                foregroundColor: context.colors.textPrimary,
                                overlayColor: context.colors.textPrimary,
                              ),
                              child: Text(
                                'Clear All',
                                style: GoogleFonts.manrope(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: context.colors.textPrimary,
                                ),
                              ),
                            ),
                            Consumer(
                              builder: (context, ref, _) {
                                final filteredCars = ref.watch(
                                  draftFilteredCarsProvider,
                                );
                                final hasNoCars =
                                    filteredCars.value?.isEmpty ?? false;
                                final label = filteredCars.when(
                                  data: (cars) => cars.isEmpty
                                      ? 'No Cars Found'
                                      : 'Show ${cars.length} Cars',
                                  loading: () => 'Show Cars',
                                  error: (_, _) => 'Show Cars',
                                );
                                return ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: context.colors.accent,
                                    foregroundColor: context.colors.onAccent,
                                    disabledBackgroundColor:
                                        context.colors.surface,
                                    disabledForegroundColor:
                                        context.colors.textMuted,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(50),
                                    ),
                                  ),
                                  onPressed: hasNoCars
                                      ? null
                                      : () {
                                          ref
                                              .read(carFilterProvider.notifier)
                                              .replaceWith(
                                                ref.read(draftFilterProvider),
                                              );
                                          Navigator.pop(context);
                                        },
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        if (hasNoCars) ...[
                                          Icon(
                                            Icons.search_off_rounded,
                                            size: 18,
                                            color: context.colors.textMuted,
                                          ),
                                          const SizedBox(width: 6),
                                        ],
                                        Text(
                                          label,
                                          style: GoogleFonts.manrope(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w500,
                                            color: hasNoCars
                                                ? context.colors.textMuted
                                                : context.colors.onAccent,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
      elevation: 2.0,
      fillColor: context.colors.accent,
      padding: EdgeInsets.all(15.0),
      shape: CircleBorder(),
      constraints: BoxConstraints(minWidth: 0.0),
      child: Icon(Icons.tune, size: 26.0, color: context.colors.onAccent),
    );
  }
}
