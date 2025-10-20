import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:task_managment_app/task_management_main_page.dart';
import 'ui/widgets/task_activity_widget.dart';

class TaskManagementStartPage extends StatefulWidget {
  const TaskManagementStartPage({super.key});

  @override
  State<TaskManagementStartPage> createState() =>
      _TaskManagementStartPageState();
}

class _TaskManagementStartPageState extends State<TaskManagementStartPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          /// 🧩 1st Task Card (top)
          Positioned.fill(
            top: 160,
            left: 120,
            right: -72,
            child: Transform(
              transform: Matrix4.identity()
                ..rotateX(0.2)
                ..rotateY(.6)
                ..rotateZ(.005),
              child: Container(
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: .05),
                      blurRadius: 1,
                      spreadRadius: 1,
                    ),
                  ],
                ),
                child: const TaskActivityWidget(
                  title: "UI Redesign",
                  subtitle: "Due Today • 4:00 PM",
                  progress: 0.6,
                  color: Colors.blue,
                ),
              ),
            ),
          ),

          /// 🧩 2nd Task Card (middle)
          Positioned.fill(
            top: 240,
            left: 72,
            right: -24,
            child: Transform(
              transform: Matrix4.identity()
                ..rotateX(0.2)
                ..rotateY(.4)
                ..rotateZ(.008),
              child: Container(
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: .05),
                      blurRadius: 1,
                      spreadRadius: 1,
                    ),
                  ],
                ),
                child: const TaskActivityWidget(
                  title: "Marketing Plan",
                  subtitle: "Tomorrow • 9:00 AM",
                  progress: 0.3,
                  color: Colors.orange,
                ),
              ),
            ),
          ),

          /// 🧩 3rd Task Card (bottom)
          Positioned.fill(
            top: 320,
            left: 42,
            right: -24,
            bottom: 0,
            child: Transform(
              transform: Matrix4.identity()
                ..rotateX(0.2)
                ..rotateY(.3)
                ..rotateZ(-.1),
              child: Container(
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: .05),
                      blurRadius: 1,
                      spreadRadius: 1,
                    ),
                  ],
                ),
                child: const TaskActivityWidget(
                  title: "Client Feedback",
                  subtitle: "Next Week • 2:00 PM",
                  progress: 0.8,
                  color: Colors.green,
                ),
              ),
            ),
          ),

          /// 🚀 Bottom Section (Text + Button)
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(24),
              color: Colors.white,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    "Stay Organized, Stay\nProductive",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const Gap(6),
                  const Text(
                    "Manage your tasks effortlessly and boost your\nefficiency with smart planning.",
                    textAlign: TextAlign.center,
                  ),
                  const Gap(32),
                  InkWell(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => const TaskManagementMainPage(),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      decoration: const ShapeDecoration(
                        shape: StadiumBorder(),
                        color: Colors.black,
                      ),
                      child: const Center(
                        child: Text(
                          "Get Started",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                  const Gap(24),
                  const Text(
                    "Already have an account? Login",
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
