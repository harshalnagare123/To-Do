import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:todo/ui/theme.dart'; // Make sure this file includes dark and light themes.
import 'package:todo/ui/widgets/input_field.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:todo/ui/widgets/button2.dart';
import 'package:todo/controllers/date_controller.dart';
import '../controllers/task_controller.dart';
import '../models/task.dart';

class AddTaskPage extends StatefulWidget {
  final Task? task; // Optional task for editing

  const AddTaskPage({Key? key, this.task}) : super(key: key);

  @override
  State<AddTaskPage> createState() => _AddTaskPageState();
}

class _AddTaskPageState extends State<AddTaskPage> {
  @override
  void initState() {
    super.initState();
    if (widget.task != null) {
      _titleController.text = widget.task!.title!;
      _noteController.text = widget.task!.note!;
      _selectedDate = DateFormat.yMd().parse(widget.task!.date!);
      _Time = widget.task!.startTime!;
      _selectedRemind = widget.task!.remind!;
      _selectedRepeat = widget.task!.repeat!;
      _selectedColor = widget.task!.color!;
    }
  }

  final TaskController _taskController = Get.put(TaskController());
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _noteController = TextEditingController();

  DateTime _selectedDate = DateTime.now();
  String _Time = DateFormat("hh:mm a").format(DateTime.now()).toString();
  int _selectedRemind = 0;
  List<int> remindList = [0, 5, 10, 15, 20];

  String _selectedRepeat = "None";
  List<String> repeatList = ["None", "Daily"];
  int _selectedColor = 0;

  @override
  Widget build(BuildContext context) {
    final dateSynchController = Get.put(DateSynchController());
    _selectedDate = dateSynchController.dateTime;

    // Get current theme colors
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor = isDarkMode ? Colors.black : tdBGColor;
    final textColor = isDarkMode ? Colors.white : Colors.black;
    final iconColor = isDarkMode ? Colors.white : Colors.black;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: backgroundColor,
        leading: GestureDetector(
          onTap: () {
            Get.back();
          },
          child: Icon(
            Icons.arrow_back_ios,
            size: 20,
            color: iconColor,
          ),
        ),
        actions: const [SizedBox(width: 15)],
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.only(left: 20, right: 20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.task == null ? "Add Task" : "Update Task",
                  style: headingStyle.copyWith(color: textColor),
                  textAlign: TextAlign.left,
                ),
                MyInputField(
                  title: "Task Title",
                  hint: "Enter task title",
                  controller: _titleController,
                ),
                const SizedBox(height: 5),
                MyInputField(
                  title: "Note",
                  hint: "Enter note",
                  controller: _noteController,
                ),
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          _getTimeFromUser(isStartTime: true);
                        },
                        child: MyInputField(
                          title: "Time",
                          hint: _Time,
                          widget:
                              Icon(Icons.access_time_rounded, color: iconColor),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                Row(children: [
                  Expanded(
                    child: MyInputField(
                      title: "Remind",
                      hint: "$_selectedRemind min early",
                      widget: DropdownButton(
                        icon: Icon(Icons.keyboard_arrow_down, color: iconColor),
                        iconSize: 32,
                        elevation: 4,
                        style: subTitleStyle.copyWith(color: textColor),
                        underline: Container(height: 0),
                        onChanged: (String? newValue) {
                          setState(() {
                            _selectedRemind = int.parse(newValue!);
                          });
                        },
                        items:
                            remindList.map<DropdownMenuItem<String>>((int value) {
                          return DropdownMenuItem<String>(
                            value: value.toString(),
                            child: Text(value.toString(),
                                style: TextStyle(color: textColor)),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: MyInputField(
                      title: "Repeat",
                      hint: "$_selectedRepeat",
                      widget: DropdownButton(
                        icon: Icon(Icons.keyboard_arrow_down, color: iconColor),
                        iconSize: 32,
                        elevation: 4,
                        style: subTitleStyle.copyWith(color: textColor),
                        underline: Container(height: 0),
                        onChanged: (String? newValue) {
                          setState(() {
                            _selectedRepeat = newValue!;
                          });
                        },
                        items: repeatList
                            .map<DropdownMenuItem<String>>((String? value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child:
                                Text(value!, style: TextStyle(color: textColor)),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ]),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ThemeButton(
                      label: widget.task == null ? "Add Task" : "Update Task",
                      onTap: () {
                        _validateData(dateSynchController.dateTime);
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  _validateData(DateTime dateTime) {
    if (_titleController.text.isNotEmpty) {
      if (widget.task == null) {
        _addTaskToDb(dateTime); // It's a new task
      } else {
        _updateTaskInDb(dateTime); // It's an existing task
      }
      Get.back();
    } else {
      Get.snackbar("Required", "Title is required!",
          borderColor: Colors.black87,
          borderWidth: 2,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.blue.shade300,
          colorText: pinkClr,
          icon: Icon(Icons.warning_amber_rounded, color: Colors.red));
    }
  }

  _updateTaskInDb(DateTime dateTime) async {
    widget.task!.title = _titleController.text;
    widget.task!.note = _noteController.text;
    widget.task!.date = DateFormat.yMd().format(dateTime);
    widget.task!.startTime = _Time;
    widget.task!.remind = _selectedRemind;
    widget.task!.repeat = _selectedRepeat;
    widget.task!.color = _selectedColor;
    widget.task!.isCompleted = 0;

    await _taskController.updateTask(widget.task!);
  }

  _addTaskToDb(DateTime dateTime) async {
    if (_titleController.text.isNotEmpty) {
      int value = await _taskController.addTask(
        task: Task(
          title: _titleController.text,
          note: _noteController.text,
          date: DateFormat.yMd().format(dateTime),
          startTime: _Time,
          remind: _selectedRemind,
          repeat: _selectedRepeat,
          color: _selectedColor,
          isCompleted: 0,
        ),
      );
      Get.back();
    } else {
      Get.snackbar("Required", "Title is required!",
          borderColor: Colors.black87,
          borderWidth: 2,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.blue.shade300,
          colorText: Colors.black,
          icon: Icon(Icons.warning_amber_rounded, color: Colors.red));
    }
  }

  _showTimePicker() {
    return showTimePicker(
      initialEntryMode: TimePickerEntryMode.dial,
      context: context,
      initialTime: TimeOfDay(
        hour: int.parse(_Time.split(":")[0]),
        minute: int.parse(_Time.split(":")[1].split(" ")[0]),
      ),
    );
  }

  _getTimeFromUser({required bool isStartTime}) async {
    var pickedTime = await _showTimePicker();
    String _formattedTime = pickedTime.format(context);
    if (pickedTime == null) {
      print("Time cancelled.");
    } else {
      setState(() {
        _Time = _formattedTime;
      });
    }
  }
}
