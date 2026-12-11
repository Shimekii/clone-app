import 'package:evgo_clone/styles/back_label.dart';
import 'package:evgo_clone/styles/booking_button.dart';
import 'package:flutter/material.dart';

class BookingConfirmScreen extends StatefulWidget {
  final String stationName;
  final int connector;
  final DateTime selectedDate;
  final TimeOfDay selectedTime;

  const BookingConfirmScreen({
    super.key,
    required this.stationName,
    required this.connector,
    required this.selectedDate,
    required this.selectedTime
  });

  @override
  State<BookingConfirmScreen> createState() => _BookingConfirmScreen();
}

class _BookingConfirmScreen extends State<BookingConfirmScreen> {



  @override
  Widget build(BuildContext context) {


    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BackLabel(label: "Забронировать"),
              SizedBox(height: 24),
              Text(widget.stationName, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold), textAlign: TextAlign.left),
              SizedBox(height: 16),
              Text("Вы забронировали коннектор ${widget.connector.toString()} на ${widget.selectedDate.toLocal().toString().split(' ')[0]} в ${widget.selectedTime.format(context)}", 
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 12, height: 1.1),
              ),
              Spacer(),
              BookingButton(
                label: "Назад",
                onPressed: () => {}
              )
            ]
          )
        ),
      )
    );
  }
}