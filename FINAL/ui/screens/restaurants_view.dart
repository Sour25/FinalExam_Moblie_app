import 'package:flutter/material.dart';
import '../../models/restaurant.dart';
import '../../models/restaurant_type.dart';
import 'restaurant_comments_view.dart';
import 'package:first_app/FINAL/ui/widgets/chip/restaurant_type_chip.dart';
import 'package:first_app/FINAL/ui/widgets/chip/stars_chip.dart';
import 'package:first_app/FINAL/ui/widgets/chip/checkbox.dart';

class RestaurantsView extends StatefulWidget {
  final List<Restaurant> restaurants;

  const RestaurantsView({super.key, required this.restaurants});

  @override
  State<RestaurantsView> createState() => _RestaurantsViewState();
}

class _RestaurantsViewState extends State<RestaurantsView> {
  bool onlyKhmer = false;

  List<Restaurant> get filtered {
    if (!onlyKhmer) return widget.restaurants;
    return widget.restaurants
        .where((r) => r.type == RestaurantType.khmer)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Restaurants")),
      body: Column(
        children: [
          KhmerFilterCheckbox(
            value: onlyKhmer,
            onChanged: (v) => setState(() => onlyKhmer = v),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final r = filtered[index];
                return ListTile(
                  title: Text(r.name),
                  subtitle: Row(
                    children: [
                      RestaurantTypeChip(type: r.type),
                      const SizedBox(width: 8),
                      StarsChip(rate: r.averageRate),
                    ],
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => RestaurantCommentsView(r),
                      ),
                    ).then((_) => setState(() {}));
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
