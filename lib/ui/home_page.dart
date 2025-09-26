import 'package:date_picker_timeline/date_picker_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:todo/services/notification_services.dart';
import 'package:todo/services/theme_services.dart';
import 'package:todo/ui/theme.dart';
import 'package:todo/ui/widgets/task_tile.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:todo/controllers/date_controller.dart';
import '../controllers/task_controller.dart';
import '../models/task.dart';
import 'add_task_bar.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  HomePageState createState() => HomePageState();
}

class HomePageState extends State<HomePage> {
  DateTime _selectedDate = DateTime.now();
  final _taskController = Get.put(TaskController());
  var notifyHelper;

  @override
  void initState() {
    super.initState();
    notifyHelper = NotifyHelper();
    notifyHelper.initializeNotification();
  }

  @override
  Widget build(BuildContext context) {
    final dateSynchController = Get.put(DateSynchController());

    return Scaffold(
      appBar: _appBar(context),
      backgroundColor: Get.isDarkMode ? Colors.black87 : tdBGColor,
      body: Column(
        children: [
          _addTaskBar(),
          _addDateBar(),
          SizedBox(height: 10),
          _showTasks()
        ],
      ),
    );
  }

  _showTasks() {
    return Expanded(
      child: Obx(() {
        // Sort tasks by start time
        List<Task> sortedTasks = List.from(_taskController.taskList);
        sortedTasks.sort((a, b) {
          DateTime aStartTime = DateFormat.jm().parse(a.startTime.toString());
          DateTime bStartTime = DateFormat.jm().parse(b.startTime.toString());
          return aStartTime.compareTo(bStartTime);
        });

        return ListView.builder(
          itemCount: sortedTasks.length,
          itemBuilder: (_, index) {
            Task task = sortedTasks[index];
            print(task.toJson());

            if (task.repeat == 'Daily') {
              DateTime date = DateFormat.jm().parse(task.startTime.toString());
              var myTime = DateFormat("HH:mm").format(date);
              notifyHelper.scheduledNotification(
                int.parse(myTime.toString().split(":")[0]),
                int.parse(myTime.toString().split(":")[1]),
                task,
              );

              return AnimationConfiguration.staggeredList(
                position: index,
                child: SlideAnimation(
                  child: FadeInAnimation(
                    child: GestureDetector(
                      onTap: () async {
                        await Get.to(() => AddTaskPage(task: task));
                        _taskController.getTasks();
                      },
                      onLongPress: () {
                        _showBottomSheet(context, task);
                      },
                      child: TaskTile(
                        task,
                        onTaskChanged: (Task updatedTask) {
                          setState(() {
                            updatedTask.isCompleted = updatedTask.isCompleted == 0 ? 1 : 0;
                            _taskController.updateTask(updatedTask);

                            if (updatedTask.isCompleted == 1) {
                              Fluttertoast.showToast(
                                msg: "Congratulations !\n   You have completed a new task...   ",
                                toastLength: Toast.LENGTH_LONG,
                                gravity: ToastGravity.BOTTOM,
                                backgroundColor: Colors.blue.shade300,
                                textColor: Colors.white,
                                fontSize: 16.0,
                              );
                            }
                          });
                        },
                      ),
                    ),
                  ),
                ),
              );
            }

            if (task.date == DateFormat.yMd().format(_selectedDate) &&
                (task.remind == 0 ||
                    task.remind == 5 ||
                    task.remind == 10 ||
                    task.remind == 15 ||
                    task.remind == 20)) {
              DateTime date = new DateFormat.jm().parse(task.startTime.toString());
              var reminddate = date.subtract(
                task.remind == 5
                    ? const Duration(days: 0, hours: 0, minutes: 5, seconds: 0)
                    : task.remind == 10
                    ? const Duration(days: 0, hours: 0, minutes: 10, seconds: 0)
                    : task.remind == 15
                    ? const Duration(days: 0, hours: 0, minutes: 15, seconds: 0)
                    : task.remind == 20
                    ? const Duration(days: 0, hours: 0, minutes: 20, seconds: 0)
                    : const Duration(days: 0, hours: 0, minutes: 00, seconds: 0),
              );
              var myTime = DateFormat('HH:mm').format(reminddate);
              notifyHelper.scheduledNotification(
                int.parse(myTime.toString().split(":")[0]),
                int.parse(myTime.toString().split(":")[1]),
                task,
              );

              return AnimationConfiguration.staggeredList(
                position: index,
                child: SlideAnimation(
                  child: FadeInAnimation(
                    child: GestureDetector(
                      onTap: () async {
                        await Get.to(() => AddTaskPage(task: task));
                        _taskController.getTasks();
                      },
                      onLongPress: () {
                        _showBottomSheet(context, task);
                      },
                      child: TaskTile(
                        task,
                        onTaskChanged: (Task updatedTask) {
                          setState(() {
                            updatedTask.isCompleted = updatedTask.isCompleted == 0 ? 1 : 0;
                            _taskController.updateTask(updatedTask);

                            if (updatedTask.isCompleted == 1) {
                              Fluttertoast.showToast(
                                msg: "Congratulations !\n   You have completed a new task...   ",
                                toastLength: Toast.LENGTH_LONG,
                                gravity: ToastGravity.BOTTOM,
                                backgroundColor: Colors.blue.shade300,
                                textColor: Colors.white,
                                fontSize: 16.0,
                              );
                            }
                          });
                        },
                      ),
                    ),
                  ),
                ),
              );
            } else {
              return Container();
            }
          },
        );
      }),
    );
  }


  _addDateBar() {
    return Container(
      margin: const EdgeInsets.only(top: 20, left: 20, right: 10),
      child: DatePicker(DateTime.now(),
          height: 100,
          width: 80,
          initialSelectedDate: DateTime.now(),
          selectionColor:
              Get.isDarkMode ? Colors.blue.shade300 : Colors.blue.shade300,
          selectedTextColor: Get.isDarkMode ? Colors.white : Colors.white,
          dateTextStyle: GoogleFonts.poppins(
              textStyle: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Get.isDarkMode
                      ? Colors.white
                      : Colors.grey.shade500)),
          dayTextStyle: GoogleFonts.poppins(
              textStyle: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Get.isDarkMode
                      ? Colors.white
                      : Colors.grey.shade500)),
          monthTextStyle: GoogleFonts.poppins(
              textStyle: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Get.isDarkMode
                      ? Colors.white
                      : Colors.grey.shade500)), onDateChange: (date) {
        setState(() {
          _selectedDate = date;
        });
      }),
    );
  }

  _addTaskBar() {
    return Container(
      margin: const EdgeInsets.only(left: 20, right: 20, top: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Today",
                  style: headingStyle,
                ),
                SizedBox(height: 5),
                Text(DateFormat.yMMMMd().format(DateTime.now()),
                    style: subHeadingStyle),
              ],
            ),
          ),
          FloatingActionButton(
            backgroundColor: Colors.blue.shade300,
            child: Icon(Icons.add, size: 30),
            onPressed: () async {
              await Get.to(() => AddTaskPage());
              _taskController.getTasks();
            },
          ),
        ],
      ),
    );
  }

  _appBar(BuildContext context) {
    return AppBar(
      elevation: 0,
      backgroundColor: Get.isDarkMode ? Colors.black87 : tdBGColor,
      title: Text(
        "ToDo",
        style: headingStyle,
      ),
      centerTitle: true,
      leading: GestureDetector(
        onTap: () {
          ThemeService().switchTheme();
          notifyHelper.displayNotification(
              title: "Theme Changed",
              body: Get.isDarkMode ? "Activated Light Theme" : "Activated Dark Theme");
        },
        child: Icon(
          Get.isDarkMode ? Icons.wb_sunny_outlined : Icons.nightlight_round,
          size: 24, // Slightly larger icon for better visibility
          color: Theme.of(context).iconTheme.color,
        ),
      ),
      // // actions: [
      // //   PopupMenuButton<int>(
      // //     shape: RoundedRectangleBorder(
      // //       borderRadius: BorderRadius.circular(16), // More curved border
      // //       side: BorderSide(
      // //         color: Colors.grey.shade300, // Light grey border to distinguish the popup
      // //         width: 1,
      // //       ),
      // //     ),
      // //     icon: Icon(Icons.more_vert, color: Theme.of(context).iconTheme.color),
      // //     onSelected: (value) {
      // //       if (value == 1) {
      // //         // About action
      // //         Get.snackbar("About", "This is the about section.");
      // //       } else if (value == 2) {
      // //         // Rate Us action
      // //         Get.snackbar("Rate Us", "Please rate our app!");
      // //       } else if (value == 3) {
      // //         // Check for Update action
      // //         Get.snackbar("Check for Updates", "You are using the latest version.");
      // //       }
      // //     },
      // //     itemBuilder: (BuildContext context) => [
      // //       PopupMenuItem(
      // //         value: 1,
      // //         child: Center(
      // //           child: Text(
      // //             "About",
      // //             style: TextStyle(
      // //               fontWeight: FontWeight.w500, // Slightly bolder font for distinction
      // //               fontSize: 16,
      // //             ),
      // //           ),
      // //         ),
      // //       ),
      // //       PopupMenuDivider(), // Divider between items
      // //       PopupMenuItem(
      // //         value: 2,
      // //         child: Center(
      // //           child: Text(
      // //             "Rate Us",
      // //             style: TextStyle(
      // //               fontWeight: FontWeight.w500,
      // //               fontSize: 16,
      // //             ),
      // //           ),
      // //         ),
      // //       ),
      // //       PopupMenuDivider(),
      // //       PopupMenuItem(
      // //         value: 3,
      // //         child: Center(
      // //           child: Text(
      // //             "Check for Update",
      // //             style: TextStyle(
      // //               fontWeight: FontWeight.w500,
      // //               fontSize: 16,
      // //             ),
      // //           ),
      // //         ),
      // //       ),
      // //     ],
      // //     color: Get.isDarkMode ? Colors.black   : Colors.white, // White background in light mode
      // //   ),
      // ],
    );
  }


  _showBottomSheet(BuildContext context, Task task) {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (task.isCompleted == 0)
              _bottomSheetButton(
                label: "Mark as Completed",
                onTap: () {
                  _taskController.toggleTaskCompletion(task);
                  Get.back();
                },
                clr: Colors.green,
                context: context,
              ),
            _bottomSheetButton(
              label: "Delete Task",
              onTap: () {
                _taskController.deleteTask(task);
                Get.back();
              },
              clr: Colors.redAccent,
              context: context,
            ),
            _bottomSheetButton(
              label: "Close",
              onTap: () {
                Get.back();
              },
              clr: Colors.grey,
              isClose: true,
              context: context,
            ),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }

  _bottomSheetButton({
    required String label,
    required Function()? onTap,
    required Color clr,
    bool isClose = false,
    required BuildContext context,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        height: 50,
        decoration: BoxDecoration(
          color: isClose ? Colors.transparent : clr,
          border: Border.all(
            width: 2,
            color: isClose ? Theme.of(context).dividerColor : clr,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: isClose
                  ? Theme.of(context).textTheme.bodyLarge?.color
                  : Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }
}
