import 'restaurant_type.dart';

class RestaurantComment {
  final String feedback;
  final int rate;

  RestaurantComment({required this.feedback, required this.rate});
}

class Restaurant {
  final String name;
  final String address;
  final RestaurantType type;
  final List<RestaurantComment> comments;

  Restaurant({
    required this.name,
    required this.address,
    required this.type,
    required this.comments,
  });

  double get averageRate {
    if (comments.isEmpty) return 0;
    final total = comments.fold(0, (sum, c) => sum + c.rate);
    return total / comments.length;
  }
}
