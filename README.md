# 🎯 HabitMaster Pro

**Task & Habit Tracker with Streaks** - A modern, offline-first Flutter application for building better habits and tracking your progress.

![Flutter](https://img.shields.io/badge/Flutter-3.8+-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.8+-0175C2?logo=dart)
![License](https://img.shields.io/badge/License-MIT-green)

## ✨ Features

### 🎯 Habit Management
- **Create & Track Habits**: Build custom habits with flexible scheduling
- **Smart Scheduling**: Daily, weekly, or custom day patterns
- **Visual Customization**: Choose from vibrant colors and emoji icons
- **Reminders**: Set optional reminders to stay on track

### 🔥 Streak Tracking
- **Current Streak**: Track consecutive days of completion
- **Longest Streak**: See your best performance
- **Streak Levels**: Progress from Beginner to Platinum (365+ days)
- **Motivational Messages**: Get encouragement based on your progress

### 📊 Statistics & Visualizations
- **Calendar View**: Monthly calendar showing completion history
- **Progress Charts**: Visual representation of your habits over time
- **Completion Rate**: Track your success percentage
- **Missing Days**: Identify gaps in your routine

### ✅ Task Management
- **To-Do Lists**: Manage daily tasks alongside habits
- **Priority Levels**: Organize by low, medium, or high priority
- **Due Dates**: Set deadlines and track overdue items
- **Recurring Tasks**: Support for repeating tasks

### 💾 Offline-First
- **Local Database**: All data stored securely on your device
- **No Backend Required**: Works completely offline
- **Fast & Responsive**: Instant updates with reactive data streams
- **Privacy-Focused**: Your data never leaves your device

## 🏗️ Architecture

HabitMaster Pro follows **Clean Architecture** principles with clear separation of concerns:

```
lib/
├── core/                       # Core utilities & constants
│   ├── constants/              # App-wide constants (colors, strings, etc.)
│   ├── error/                  # Error handling & exceptions
│   ├── theme/                  # App theme configuration
│   └── util/                   # Helper utilities
│
├── features/                   # Feature modules
│   ├── habits/                 # Habit tracking feature
│   │   ├── domain/             # Business logic layer
│   │   │   ├── entities/       # Pure Dart models
│   │   │   ├── repositories/   # Repository interfaces
│   │   │   └── usecases/       # Business use cases
│   │   ├── data/               # Data layer
│   │   │   ├── datasources/    # Data sources (local DB)
│   │   │   ├── models/         # Data models
│   │   │   └── repositories/   # Repository implementations
│   │   └── presentation/       # UI layer
│   │       ├── providers/      # Riverpod state management
│   │       ├── widgets/        # Reusable widgets
│   │       └── screens/        # Screen components
│   │
│   ├── tasks/                  # Task management feature
│   ├── dashboard/              # Dashboard & overview
│   └── statistics/             # Statistics & analytics
│
└── infra/                      # Infrastructure
    ├── database/               # Drift database configuration
    │   ├── tables/             # Table definitions
    │   ├── daos/               # Data Access Objects
    │   └── converters/         # Type converters
    └── notifications/          # Local notifications
```

## 🛠️ Tech Stack

### Core
- **Flutter SDK** (3.8+)
- **Dart** (3.8+)

### Database & Persistence
- **Drift** (2.20+) - Reactive SQLite wrapper
- **sqlite3_flutter_libs** - SQLite implementation
- **path_provider** - File system access

### State Management
- **flutter_riverpod** (2.6+) - Modern state management
- **riverpod_annotation** - Code generation for providers

### Code Generation
- **build_runner** - Build system
- **drift_dev** - Drift code generator
- **freezed** - Immutable models
- **json_serializable** - JSON serialization

### UI & Visualization
- **google_fonts** - Custom typography (Inter font)
- **fl_chart** - Beautiful charts
- **table_calendar** - Calendar widget
- **shimmer** - Loading animations

### Utilities
- **intl** - Internationalization & date formatting
- **uuid** - Unique ID generation
- **timezone** - Timezone support

### Notifications (Optional)
- **flutter_local_notifications** - Local push notifications

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.8 or higher
- Dart SDK 3.8 or higher

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/habit_master.git
   cd habit_master
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate code**
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

### Building for Production

**Android**
```bash
flutter build apk --release
```

**iOS**
```bash
flutter build ios --release
```

**Windows**
```bash
flutter build windows --release
```

## 📱 Screenshots

_Coming soon..._

## 🎨 Design Philosophy

HabitMaster Pro features a **modern, premium design** with:

- **Dark Mode First**: Optimized for OLED displays
- **Vibrant Colors**: Eye-catching gradients and accent colors
- **Glassmorphism**: Modern frosted glass effects
- **Smooth Animations**: Micro-interactions for better UX
- **Material 3**: Latest Material Design guidelines
- **Google Fonts**: Professional typography with Inter font

## 📊 Database Schema

### Habits Table
- Basic info (name, description, icon, color)
- Frequency settings (daily, weekly, custom days)
- Reminder configuration
- Cached streak statistics

### Habit Logs Table
- Completion records
- One entry per habit per day
- Optional notes

### Tasks Table
- Task details (name, description, priority)
- Due dates and completion status
- Recurring task support

## 🔧 Development

### Code Generation

Run code generation when you modify:
- Drift tables or DAOs
- Freezed models
- Riverpod providers with annotations

```bash
dart run build_runner watch
```

### Linting

```bash
flutter analyze
```

### Testing

```bash
flutter test
```

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the project
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Drift team for the powerful database solution
- Riverpod team for excellent state management
- All open-source contributors

## 📧 Contact

For questions or feedback, please open an issue on GitHub.

---

**Made with ❤️ and Flutter**
