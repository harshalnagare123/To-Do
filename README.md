# 📝 To-Do - Flutter Task Manager

<p align="center">
  <img src="images/icon.png" width="150" alt="To-Do App Icon"/>
</p>

<p align="center">
  <strong>A simple and elegant Task Manager / Todo application built with Flutter</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter"/>
  <img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart"/>
  <img src="https://img.shields.io/badge/SQLite-07405E?style=for-the-badge&logo=sqlite&logoColor=white" alt="SQLite"/>
  <img src="https://img.shields.io/badge/License-MIT-green.svg?style=for-the-badge" alt="License"/>
</p>

---

## 📖 Overview

To-Do is a straightforward task management application. This Flutter-based app helps users organize their daily tasks efficiently with a clean interface, local notifications, and reliable data storage.

## 📸 Screenshots

<img width="120" height="260" alt="Apple iPhone 11 Pro Max Screenshot 1" src="https://github.com/user-attachments/assets/c87e01a8-6a16-4f65-a51b-208d710bf2af" /> <img width="120" height="260" alt="Apple iPhone 11 Pro Max Screenshot 2" src="https://github.com/user-attachments/assets/912af0e3-ca89-4b4b-888a-b436e2baa87b" /> <img width="120" height="260" alt="Apple iPhone 11 Pro Max Screenshot 3" src="https://github.com/user-attachments/assets/f930628e-24be-4858-8167-066bf8392e74" /> <img width="120" height="260" alt="Apple iPhone 11 Pro Max Screenshot 4" src="https://github.com/user-attachments/assets/206be290-9089-471f-9df5-a1851a362f72" /> <img width="120" height="260" alt="Apple iPhone 11 Pro Max Screenshot 5" src="https://github.com/user-attachments/assets/757ea0b7-a79a-4e61-a576-f061bd218129" /> <img width="120" height="260" alt="Apple iPhone 11 Pro Max Screenshot 6" src="https://github.com/user-attachments/assets/17b1aec0-a04e-4b15-ba9c-447845d9796e" /> <img width="120" height="260" alt="Apple iPhone 11 Pro Max Screenshot 7" src="https://github.com/user-attachments/assets/dcd733fd-1281-49bf-823a-9679ecb82430" />

## ✨ Key Features

### 📅 Task Management
- ✅ **Create & Edit Tasks** - Add tasks with titles and notes
- 📆 **Date Selection** - Interactive date picker timeline for scheduling tasks
- ⏰ **Time Management** - Set time for your tasks
- 🔄 **Repeat Tasks** - Support for daily recurring tasks (None/Daily)
- ✔️ **Task Completion** - Mark tasks as complete
- 🗑️ **Delete Tasks** - Remove tasks with bottom sheet action

### 🔔 Notifications
- ⏰ **Scheduled Reminders** - Get notified at task time
- 🕐 **Custom Reminder Times** - Choose from 0, 5, 10, 15, or 20 minutes before
- 📢 **Local Notifications** - Flutter Local Notifications integration
- 🌍 **Timezone Support** - Accurate notifications based on device timezone

### 💾 Data Persistence
- 🗄️ **SQLite Database** - Reliable local data storage
- 💨 **GetStorage** - Fast key-value storage for app preferences (theme settings)
- 🔄 **Real-time Updates** - Instant UI updates using GetX state management

## 🛠️ Tech Stack

### Framework & Language
- **Flutter SDK** - Cross-platform UI framework
- **Dart (>=2.18.5 <3.0.0)** - Programming language

### State Management & Navigation
- **GetX** - Reactive state management and navigation
- **Get Storage** - Lightweight key-value storage

### Database & Persistence
- **SQLite (sqflite)** - Local database for task storage
- **Path Provider** - File system path access

### UI/UX Libraries
- **Google Fonts** - Custom typography
- **Date Picker Timeline** - Interactive date selection
- **Flutter Staggered Animations** - Beautiful list animations
- **Fluttertoast** - Toast notifications for user feedback

### Notifications
- **Flutter Local Notifications (v9.1.5)** - Local push notifications
- **Flutter Native Timezone** - Timezone handling

### Additional Features
- **Intl** - Internationalization and date formatting
- **Permission Handler (v9.2.0)** - Runtime permission management
- **Cupertino Icons** - iOS-style icons

## 📁 Project Structure

```
To-Do/
├── android/                 # Android-specific files
├── ios/                     # iOS-specific files
├── web/                     # Web-specific files
├── images/                  # App assets and icons
│   └── icon.png            # App icon
├── lib/                     # Main application code
│   ├── controllers/         # Business logic controllers
│   │   ├── date_controller.dart      # Date synchronization
│   │   └── task_controller.dart      # Task CRUD operations
│   ├── db/                  # Database layer
│   │   └── db_helper.dart           # SQLite database helper
│   ├── models/              # Data models
│   │   └── task.dart                # Task model
│   ├── services/            # App services
│   │   ├── notification_services.dart  # Notification handling
│   │   └── theme_services.dart         # Theme management
│   ├── ui/                  # User interface
│   │   ├── widgets/                   # Reusable UI widgets
│   │   │   └── task_tile.dart         # Task list item widget
│   │   ├── add_task_bar.dart          # Add/Edit task screen
│   │   ├── home_page.dart             # Main home screen
│   │   └── theme.dart                 # Theme definitions
│   └── main.dart            # App entry point
├── test/                    # Unit and widget tests
├── .gitignore               # Git ignore rules
├── .metadata                # Flutter metadata
├── analysis_options.yaml    # Dart analyzer configuration
├── pubspec.yaml             # Project dependencies
├── pubspec.lock             # Locked dependency versions
└── README.md                # This file
```

## 🚀 Getting Started

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/harshalnagare123/To-Do.git
   cd To-Do
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**

   For Android/iOS:
   ```bash
   flutter run
   ```

   For Web:
   ```bash
   flutter run -d chrome
   ```

4. **Build for production**

   Android APK:
   ```bash
   flutter build apk --release
   ```

   iOS:
   ```bash
   flutter build ios --release
   ```

   Web:
   ```bash
   flutter build web
   ```

## 📱 Usage

### Adding a New Task

1. Tap the **+** (Floating Action Button) on the home screen
2. Fill in task details:
   - **Title** - Task name (required)
   - **Note** - Additional description (optional)
   - **Date** - Select from date picker (current date by default)
   - **Time** - Task time
   - **Remind** - Choose reminder time (0, 5, 10, 15, or 20 minutes)
   - **Repeat** - Select if task repeats (None/Daily)
3. Tap **Add Task** to save

### Managing Tasks

- **View Tasks** - Scroll through your tasks on the home screen
- **Edit Task** - Tap on any task to edit details
- **Complete Task** - Tap on a task to mark as complete or incomplete
- **Delete Task** - Tap on a task and select "Delete Task" from bottom sheet
- **Filter by Date** - Use the date picker to view tasks for specific dates

### Theme Switching

- Tap the sun/moon icon in the app bar to toggle between light and dark themes
- Theme preference is saved automatically

### Notifications

- The app will send notifications at scheduled task times
- Reminder notifications appear based on your selected reminder interval
- Ensure notification permissions are granted for the app

## 🏗️ Architecture

This project follows a clean architecture pattern:

- **MVC Pattern** - Model-View-Controller separation
- **GetX State Management** - Reactive state updates
- **Repository Pattern** - Data abstraction through DBHelper
- **Service Layer** - Business logic separation (Theme, Notifications)
- **Widget Composition** - Reusable, modular UI components

## 🐛 Known Issues & Future Enhancements

- [ ] Add task categories/tags
- [ ] Implement task priority levels
- [ ] Add search and filter functionality
- [ ] Cloud sync with Firebase
- [ ] Task sharing and collaboration
- [ ] Widget support for quick task view
- [ ] Task statistics and analytics
- [ ] Subtasks support
- [ ] Voice input for tasks

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

```
MIT License

Copyright (c) 2025 Safe Side Developers

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.
```

## 📞 Support

If you like this project, please consider:

- ⭐ Starring the repository
- 🐛 Reporting bugs via [Issues](https://github.com/harshalnagare123/To-Do/issues)
- 💡 Suggesting new features
- 🔀 Contributing to the codebase

---

[Back to Top ⬆️](#-to-do---flutter-task-manager)
