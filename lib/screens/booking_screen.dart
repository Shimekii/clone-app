import 'package:evgo_clone/screens/booking_confirm_screen.dart';
import 'package:evgo_clone/styles/back_label.dart';
import 'package:evgo_clone/styles/booking_button.dart';
import 'package:flutter/material.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({
    super.key,
    required this.stationName,
    required this.connector
  });

  final String stationName;
  final int connector;

  @override
  State<BookingScreen> createState() => _BookingScreen();
}

class _BookingScreen extends State<BookingScreen> {
  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  bool showMessage = false;

  void showBookingConfirmation() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        title: const Text("Бронирование подтверждено"),
        content: Text(
          "Станция: ${widget.stationName}\n"
          "Коннектор: ${widget.connector}\n"
          "Дата: ${selectedDate!.day}.${selectedDate!.month}.${selectedDate!.year}\n"
          "Время: ${selectedTime!.format(context)}",
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text("Понятно"),
          ),
        ],
      ),
    );
  }

  Future<void> pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (date != null) {
      setState(() {
        selectedDate = date;
      });
    }
  }

  Future<void> pickTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (time != null) {
      setState(() {
        selectedTime = time;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            children: [
              BackLabel(label: "Бронирование"),
              Image.asset("assets/images/booking.png", width: 200, height: 200),
              Text("Выберите время бронирования", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 24),

              ListTile(
                leading: const Icon(Icons.calendar_month),
                title: Text(
                  selectedDate == null
                      ? "Выбрать дату"
                      : "${selectedDate!.day}.${selectedDate!.month}.${selectedDate!.year}",
                ),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: pickDate,
              ),

              ListTile(
                leading: const Icon(Icons.access_time),
                title: Text(
                  selectedTime == null
                      ? "Выбрать время"
                      : selectedTime!.format(context),
                ),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: pickTime,
              ),

              if (showMessage)
                SizedBox(
                  width: double.infinity,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: Colors.red[100],
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                    child: const Padding(
                      padding: EdgeInsets.all(12.0),
                      child: Text(
                        "Пожалуйста, выберите дату и время для бронирования.",
                        style: TextStyle(fontSize: 12, height: 1.1),
                      ),
                    ),
                  ),
                ),

              Spacer(),
              BookingButton(
                label: "Подтвердить",
                onPressed:() {
                  if (selectedDate != null && selectedTime != null) {
                    showBookingConfirmation();
                    setState(() {
                      showMessage = false;
                    });
                  } else {
                    setState(() {
                      showMessage = true;
                    });
                  }
                },
              ),
            ],
          )
        )
      )
    );
  }
}