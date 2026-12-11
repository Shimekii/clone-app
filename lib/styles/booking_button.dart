import 'package:flutter/material.dart';

class BookingButton extends StatelessWidget {
  const BookingButton({
    super.key,
    required this.onPressed,
    required this.label,
  });

  final VoidCallback onPressed;
  final String label;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 40,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Colors.orangeAccent,
          borderRadius: BorderRadius.circular(25.0),
        ),
        child: ElevatedButton.icon(
          onPressed: onPressed,
          label: Text(label, style: TextStyle(color: Colors.white)),
          icon: Icon(Icons.bookmark, color: Colors.white),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            foregroundColor: Colors.white,
            shadowColor: Colors.transparent,
            minimumSize: const Size(
              double.infinity,
              40,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                25.0,
              ),
            ),
          ),
        )
      )
    );
  }
}