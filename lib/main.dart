import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

// ================= MODEL =================
class Task {
  String title;
  String time;
  String location;
  bool remind;
  String method;

  Task({
    required this.title,
    required this.time,
    required this.location,
    required this.remind,
    required this.method,
  });
}

// ================= APP =================
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TaskListScreen(),
    );
  }
}

// ================= MÀN HÌNH DANH SÁCH =================
class TaskListScreen extends StatefulWidget {
  @override
  _TaskListScreenState createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  List<Task> tasks = [];

  void addTask(Task task) {
    setState(() {
      tasks.add(task);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Danh sách công việc")),
      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          final t = tasks[index];
          return ListTile(
            title: Text(t.title),
            subtitle: Text("${t.time} - ${t.location}"),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () async {
          final newTask = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddTaskScreen()),
          );
          if (newTask != null) addTask(newTask);
        },
      ),
    );
  }
}

// ================= MÀN HÌNH THÊM =================
class AddTaskScreen extends StatefulWidget {
  @override
  _AddTaskScreenState createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  TextEditingController titleCtrl = TextEditingController();
  TextEditingController timeCtrl = TextEditingController();
  TextEditingController locationCtrl = TextEditingController();

  bool remind = false;
  String method = "Chuông";

  // ===== CHỌN NGÀY =====
  void pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        timeCtrl.text =
        "${picked.day}/${picked.month}/${picked.year}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Thêm công việc")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // TÊN
            TextField(
              controller: titleCtrl,
              decoration: InputDecoration(labelText: "Tên công việc"),
            ),

            // THỜI GIAN
            TextField(
              controller: timeCtrl,
              readOnly: true,
              onTap: pickDate,
              decoration: InputDecoration(
                labelText: "Thời gian",
                suffixIcon: Icon(Icons.calendar_today),
              ),
            ),

            // ĐỊA ĐIỂM
            TextField(
              controller: locationCtrl,
              decoration: InputDecoration(labelText: "Địa điểm"),
            ),

            // NHẮC VIỆC
            SwitchListTile(
              title: Text("Nhắc việc"),
              value: remind,
              onChanged: (value) {
                setState(() {
                  remind = value;
                });
              },
            ),

            // CHỌN KIỂU NHẮC
            DropdownButton<String>(
              value: method,
              items: ["Chuông", "Email", "Thông báo"]
                  .map((e) => DropdownMenuItem(
                value: e,
                child: Text(e),
              ))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  method = value!;
                });
              },
            ),

            SizedBox(height: 20),

            // NÚT LƯU
            ElevatedButton(
              onPressed: () {
                Task task = Task(
                  title: titleCtrl.text,
                  time: timeCtrl.text,
                  location: locationCtrl.text,
                  remind: remind,
                  method: method,
                );

                Navigator.pop(context, task);
              },
              child: Text("Ghi lại công việc"),
            )
          ],
        ),
      ),
    );
  }
}