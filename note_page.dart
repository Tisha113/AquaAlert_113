import 'package:flutter/material.dart';

class WaterAlertPage extends StatefulWidget {
  const WaterAlertPage({super.key});

  @override
  State<WaterAlertPage> createState() => _WaterAlertPageState();
}

class _WaterAlertPageState extends State<WaterAlertPage> {
  List<Map<String, dynamic>> alerts = [ // list of alerts (time + enabled/disabled)
    {"time": "08:00 am", "enabled": false},
    {"time": "10:00 am", "enabled": true},
    {"time": "12:30 pm", "enabled": false},
    {"time": "03:00 pm", "enabled": true},
    {"time": "07:00 pm", "enabled": false},
    {"time": "12:30 am", "enabled": false},
  ];

  void addNewAlert() { // Add  alert
    TimeOfDay selectedTime = TimeOfDay.now();
    showTimePicker(
      context: context,
      initialTime: selectedTime,
    ).then((pickedTime) {
      if (pickedTime != null) {
        setState(() {
          final formattedTime = pickedTime.format(context);
          alerts.add({"time": formattedTime, "enabled": false});
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Water alert added at ${pickedTime.format(context)}")),
        );
      }
    });
  }

  void deleteAlert(int index) { // Delete alert
    setState(() {
      alerts.removeAt(index);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Water alert deleted")),
    );
  }

  void toggleAlert(int index, bool value) { // Toggle alert
    setState(() {
      alerts[index]["enabled"] = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[50],
      appBar: AppBar(
        title: const Text("Water Alerts"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: addNewAlert,
        backgroundColor: Colors.blue,
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: alerts.length,
        itemBuilder: (context, index) {
          final alert = alerts[index];
          return Card(
            color: Colors.blue[100],
            child: ListTile(
              title: Text(
                alert["time"],
                style: const TextStyle(fontSize: 20, color: Colors.black),
              ),
              subtitle: const Text("Once"),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Switch(
                    activeColor: Colors.blue,
                    value: alert["enabled"],
                    onChanged: (value) => toggleAlert(index, value),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => deleteAlert(index),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
