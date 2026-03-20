Internship Report
Full Name: Bekassyl Alzhan
Group: 3F-3
Place of Practice: Independent Development Project, Taraz
Specialization: Mobile Application Development (Flutter)

1. Objective of the Internship
The main objective of the internship was to gain practical experience in developing cross-platform mobile applications and applying theoretical knowledge in real software development.
During the internship, the goal was to design and implement a mobile application using the Flutter framework. The project focused on creating a productivity application called TaskFlow that helps users organize tasks effectively.
The internship also aimed to develop practical skills in mobile interface design, application architecture, and implementing reliable application logic with local data persistence.

2. Description of Work Performed
During the internship, a mobile application project named TaskFlow was developed.
The application is a task organization tool that allows users to manage their daily work and personal responsibilities in a convenient and organized way.
The following key components and features were implemented:
* Welcome and onboarding screen (“TaskFlow”) shown once using persisted user settings
* Main navigation with two sections:
  * Tasks (task list)
  * Stats (progress statistics)
* Task management:
  * create new tasks
  * edit existing tasks
  * delete tasks with a confirmation dialog
  * mark tasks as completed using a checkbox
* Task details screen displaying:
  * task title
  * category
  * optional due date
  * full description
* Search feature that filters tasks by title in real time
* Categorization using predefined categories (Work, Study, Personal, Health)
* Optional due date selection via a date picker
* Statistics screen that calculates:
  * number of completed tasks
  * number of pending tasks
  * completion rate as a percentage
* Local persistence using `shared_preferences` to store:
  * tasks data
  * user settings (including onboarding completion and dark mode preference)

The application source code follows a layered structure and separates responsibilities between UI screens, view models, domain repositories, and local data sources.

3. Technologies and Tools Used
The project was developed using modern cross-platform technologies.
* Programming language: Dart
* Framework: Flutter
* Architecture approach: layered MVVM-style structure (Views + ViewModels + Repositories + Data sources)
* State management: Provider (`ChangeNotifier`)
* Navigation system: Flutter `Navigator` and `MaterialPageRoute`
* UI design: Material Design (Material 3)
* Local storage: shared_preferences
* Development environment: Visual Studio Code
* Version control system: Git
* Source code hosting platform: GitHub
* Testing platform: Android Emulator and iOS Simulator (for UI validation and feature checks)

4. Results Achieved
As a result of the internship, a functional prototype of the TaskFlow mobile application was successfully developed.
During the development process:
* the application screens and navigation were designed and implemented
* the core task workflow was completed (create, edit, delete, complete)
* search functionality was added to quickly find tasks
* task categorization and due date support were integrated into the UI and data models
* statistics were implemented using stored task data
* persistence was integrated so tasks and user settings remain available after restarting the app
* the codebase was organized into a repository and stored on GitHub

The final application prototype was tested during development and demonstrated stable behavior of its main features.

5. Professional Skills Acquired
During the internship, the following skills were developed:
* cross-platform mobile application development using Flutter
* programming with the Dart language
* applying an MVVM-style architecture with separation of concerns
* using Provider for state management and UI updates
* building user interfaces with Material Design (Material 3)
* implementing navigation, dialogs, and form validation
* implementing local persistence with shared_preferences
* using Git for version control and maintaining a structured commit history

6. Project Resources
Source code repository:
https://github.com/Bekasylkzx/newone

7. Conclusion
The internship provided valuable practical experience in mobile application development.
During the internship, a working prototype of a productivity application called TaskFlow was developed using modern cross-platform technologies. The project demonstrated the full development workflow, including UI implementation, architecture design, state management, navigation, and local data persistence.
The experience gained during the internship contributed to improving programming skills and strengthening understanding of real mobile application development practices.

