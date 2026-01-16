# VeidaLabs - Learn with Jiji

A Flutter application featuring an AI learning companion named Jiji, built for VeidaLabs assignment.

## Features

- **Interactive AI Companion**: Chat with Jiji to learn about various topics
- **Responsive Design**: Optimized for mobile, tablet, and desktop screens
- **Modern UI**: Clean and intuitive user interface
- **GetX State Management**: Efficient state management using GetX

## Technology Stack

- Flutter SDK
- GetX (State Management)
- Google Fonts (Poppins)

## Project Structure

```
lib/
├── controllers/
│   └── jiji_controller.dart    # GetX controller for managing app state
├── screens/
│   └── jiji_screen.dart        # Main screen with Jiji UI
└── main.dart                   # App entry point
```

## Getting Started

1. Clone the repository
2. Install dependencies:
   ```bash
   flutter pub get
   ```
3. Run the app:
   ```bash
   flutter run
   ```

## Responsive Breakpoints

- **Mobile**: < 600px
- **Tablet**: 600px - 1024px
- **Desktop**: >= 1024px

## Usage

1. Enter your query in the search field
2. Click the send button or press Enter
3. Jiji will provide a detailed response with explanations and resources

## Development

This project uses GetX for state management and follows Flutter best practices for responsive design.
