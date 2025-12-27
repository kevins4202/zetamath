# Zeta Math

A timed math practice application for iOS built with SwiftUI. Practice addition, subtraction, multiplication, and division with customizable settings and track your performance over time.

## Features

### Game Mode
- Timed math practice sessions with customizable duration
- Support for four operations: addition, subtraction, multiplication, and division
- Configurable number ranges for each operation
- Real-time answer validation with haptic feedback
- Performance metrics including average time per question

### Analytics
- Performance tracking with time-based filters (Today, This Week, This Month, All Time)
- Overall statistics: total games, total questions, fastest and average response times
- Timer-specific statistics: games played, best score, average questions per game
- Game history with detailed results and deletion support

### Settings
- Enable/disable individual math operations
- Customize min/max values for each operation type
- Adjustable timer duration (30s, 60s, 90s, 120s, 180s)
- Multiple user support with unique user IDs

## Requirements

- macOS 13.0 or later
- Xcode 15.0 or later
- iOS 17.0 or later (for deployment to device/simulator)

## Local Deployment

### 1. Clone the Repository

```bash
git clone git@github.com-me:kevins4202/zetamath.git
cd zetamath
```

### 2. Open the Project

```bash
open "Zeta Math.xcodeproj"
```

Alternatively, launch Xcode and use File > Open, then navigate to the `Zeta Math.xcodeproj` file.

### 3. Select a Target Device

In Xcode:
1. Click on the device selector in the toolbar (next to the play/stop buttons)
2. Choose either:
   - A simulator (e.g., "iPhone 15 Pro")
   - A connected physical device (requires developer account)

### 4. Build and Run

Press `Cmd + R` or click the Play button in the Xcode toolbar.

The app will build and launch on your selected device/simulator.

## Project Structure

```
Zeta Math/
├── Models/              # Data models (GameSettings, Question, etc.)
├── ViewModels/          # Business logic (GameViewModel, SettingsViewModel)
├── Views/               # SwiftUI views
│   ├── Game/           # Game screen components
│   ├── Results/        # Results screen components
│   └── Settings/       # Settings screen components
├── Utilities/          # Helper utilities (QuestionGenerator, TimeFormatter, etc.)
└── Zeta_MathApp.swift  # App entry point
```

## Usage

### Starting a Game
1. Launch the app to see the Settings screen
2. Enable desired math operations by toggling them on
3. Expand each operation to configure min/max value ranges
4. Set timer duration using the timer picker
5. Tap "Start Game"

### Playing
- Answer questions by typing the correct answer
- Press return or let the app auto-submit when the answer is correct
- The game ends when the timer reaches zero
- View your results including total questions answered and average time

### Viewing Analytics
- Tap "View Analytics" from the Settings screen or Results screen
- Use the segmented control to switch between Overall and By Timer views
- Select time filters to view statistics for different periods
- Tap the list icon to view detailed game history
- Swipe left on history items to delete individual games

## Data Persistence

Game history and settings are stored locally using UserDefaults. Data persists between app launches and is specific to each user ID.

## Development

Built with:
- SwiftUI for the user interface
- Combine for reactive state management
- UserDefaults for data persistence
- Native iOS haptic feedback

## License

Copyright 2025 Kevin Song
