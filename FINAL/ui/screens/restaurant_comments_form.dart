import 'package:flutter/material.dart';
import '../../models/restaurant.dart';

class RestaurantCommentsForm extends StatefulWidget {
  final Function(RestaurantComment) onAdd;

  const RestaurantCommentsForm({super.key, required this.onAdd});

  @override
  State<RestaurantCommentsForm> createState() => _RestaurantCommentsFormState();
}

class _RestaurantCommentsFormState extends State<RestaurantCommentsForm> {
  int rate = 0;
  String feedback = "";
  bool error = false;

  void submit() {
    if (feedback.isEmpty) {
      setState(() => error = true);
      return;
    }

    widget.onAdd(RestaurantComment(feedback: feedback, rate: rate));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 16,
        right: 16,
        top: 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DropdownButton<int>(
            value: rate,
            items: List.generate(
              6,
              (i) => DropdownMenuItem(value: i, child: Text("$i Stars")),
            ),
            onChanged: (v) => setState(() => rate = v!),
          ),
          TextField(
            decoration: const InputDecoration(labelText: "Feedback"),
            onChanged: (v) => feedback = v,
          ),
          if (error)
            const Text(
              "Feedback is required",
              style: TextStyle(color: Colors.red),
            ),
          const SizedBox(height: 10),
          ElevatedButton(onPressed: submit, child: const Text("COMMENT")),
        ],
      ),
    );
  }
}
