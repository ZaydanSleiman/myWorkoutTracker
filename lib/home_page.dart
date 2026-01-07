import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'history_page.dart'; // 👈 Add this import

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _formKey = GlobalKey<FormState>();

  String selectedMuscle = 'Chest';
  final TextEditingController exerciseController = TextEditingController();
  final TextEditingController setsController = TextEditingController();
  final TextEditingController repsController = TextEditingController();
  final TextEditingController durationController = TextEditingController();
  DateTime selectedDate = DateTime.now();

  List<String> muscleGroups = [
    'Chest',
    'Back',
    'Legs',
    'Arms',
    'Shoulders',
    'Abs',
    'Full Body',
  ];

  Future<void> submitWorkout() async {
    final response = await http.post(
      Uri.parse("http://zaydan.atwebpages.com/workout/addWorkout.php"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "muscle": selectedMuscle,
        "exercise": exerciseController.text,
        "sets": int.tryParse(setsController.text) ?? 0,
        "reps": int.tryParse(repsController.text) ?? 0,
        "duration": int.tryParse(durationController.text) ?? 0,
        "date": selectedDate.toIso8601String().split('T')[0],
      }),
    );

    if (response.statusCode == 200) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Workout saved!")),
      );
      _formKey.currentState?.reset();
      exerciseController.clear();
      setsController.clear();
      repsController.clear();
      durationController.clear();
      setState(() {
        selectedDate = DateTime.now();
        selectedMuscle = 'Chest';
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Failed to save workout")),
      );
    }
  }

  Future<void> pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Log Workout")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              DropdownButtonFormField<String>(
                value: selectedMuscle,
                items: muscleGroups.map((muscle) {
                  return DropdownMenuItem(
                    value: muscle,
                    child: Text(muscle),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedMuscle = value!;
                  });
                },
                decoration: InputDecoration(labelText: "Muscle Group"),
              ),
              TextFormField(
                controller: exerciseController,
                decoration: InputDecoration(labelText: "Exercise Name"),
              ),
              TextFormField(
                controller: setsController,
                decoration: InputDecoration(labelText: "Sets"),
                keyboardType: TextInputType.number,
              ),
              TextFormField(
                controller: repsController,
                decoration: InputDecoration(labelText: "Reps"),
                keyboardType: TextInputType.number,
              ),
              TextFormField(
                controller: durationController,
                decoration: InputDecoration(labelText: "Duration (minutes)"),
                keyboardType: TextInputType.number,
              ),
              SizedBox(height: 16),
              Row(
                children: [
                  Text("Date: ${selectedDate.toLocal().toString().split(' ')[0]}"),
                  Spacer(),
                  TextButton(
                    onPressed: pickDate,
                    child: Text("Pick Date"),
                  ),
                ],
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: submitWorkout,
                child: Text("Submit Workout"),
              ),
              SizedBox(height: 20),
              OutlinedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => HistoryPage()),
                  );
                },
                child: Text("View Workout History"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
