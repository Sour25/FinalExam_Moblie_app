import 'package:flutter/material.dart';
import '../../models/restaurant.dart';
import 'restaurant_comments_form.dart';
import 'package:first_app/FINAL/ui/widgets/chip/stars_chip.dart';
import 'package:first_app/FINAL/ui/widgets/chip/restaurant_type_chip.dart';

class RestaurantCommentsView extends StatefulWidget {
  final Restaurant restaurant;

  const RestaurantCommentsView(this.restaurant, {super.key});

  @override
  State<RestaurantCommentsView> createState() => _RestaurantCommentsViewState();
}

class _RestaurantCommentsViewState extends State<RestaurantCommentsView> {
  void openCommentForm() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => RestaurantCommentsForm(
        onAdd: (comment) {
          setState(() {
            widget.restaurant.comments.add(comment);
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final restaurant = widget.restaurant;

    return Scaffold(
      appBar: AppBar(title: Text(restaurant.name)),
      floatingActionButton: FloatingActionButton(
        onPressed: openCommentForm,
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          /// HEADER
          ListTile(
            title: Text(
              restaurant.name,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(restaurant.address),
                const SizedBox(height: 6),
                Row(
                  children: [
                    RestaurantTypeChip(type: restaurant.type),
                    const SizedBox(width: 8),
                    StarsChip(rate: restaurant.averageRate),
                  ],
                ),
              ],
            ),
          ),

          const Divider(),

          Expanded(
            child: restaurant.comments.isEmpty
                ? const Center(child: Text("No comments yet"))
                : ListView.builder(
                    itemCount: restaurant.comments.length,
                    itemBuilder: (context, index) {
                      final comment = restaurant.comments[index];
                      return ListTile(
                        title: Text(comment.feedback),
                        trailing: Text("⭐ ${comment.rate}"),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
