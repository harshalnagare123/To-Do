import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../models/task.dart';
import '../theme.dart';

class TaskTile extends StatelessWidget {
  final Task? task;
  final Function(Task) onTaskChanged;
  TaskTile(this.task, {required this.onTaskChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20),
      width: MediaQuery.of(context).size.width,
      margin: EdgeInsets.only(bottom: 12),
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: task!.isCompleted == 1 ? Colors.greenAccent.shade200 : _getBGClr(task?.color ?? 0),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task?.title ?? "",
                    style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black),
                    ),
                  ),
                  SizedBox(height: 5), // Adjust the spacing between title and note
                  // Conditionally render the note section
                  task?.note != null && task!.note!.trim().isNotEmpty
                      ? Text(
                        task!.note!,
                        style: GoogleFonts.poppins(
                          textStyle: TextStyle(fontSize: 14, color: Colors.grey.shade700 , fontWeight: FontWeight.w600),
                        ),
                      )
                      : Container(), // Empty container if no note is present
                  SizedBox(height: 5), // Space between note and time row
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      // Icon(
                      //   Icons.access_time_rounded,
                      //   color: Colors.black54,
                      //   size: 18,
                      // ),
                      SizedBox(width: 5),
                      Text(
                        "${task!.startTime} ",
                        style: GoogleFonts.poppins(
                          textStyle: TextStyle(fontSize: 12, color: Colors.black87 ,fontWeight: FontWeight.w500),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 10),
              height: 60,
              width: 0.5,
              color: Colors.black87.withOpacity(0.7),
            ),
            GestureDetector(
              onTap: () {
                onTaskChanged(task!);
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 600),
                decoration: BoxDecoration(
                  color: task!.isCompleted == 1 ? Colors.green : Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.grey, width: .8),
                ),
                child: Icon(
                  Icons.check,
                  color: task!.isCompleted == 1 ? Colors.white : Colors.grey,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  _getBGClr(int no) {
    switch (no) {
      case 0:
        return white;
      case 1:
        return pinkClr;
      case 2:
        return yellowClr;
      default:
        return white;
    }
  }
}
