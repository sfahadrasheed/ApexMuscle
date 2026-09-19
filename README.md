# ApexMuscle 🦁

## Mobile Capstone Project

ApexMuscle is a modern iOS fitness companion application designed to help users manage their fitness journey through workout plans, nutrition guidance, fitness calculators, and profile management.

The goal of ApexMuscle is to provide a simple and beginner-friendly fitness experience without making the application unnecessarily complicated.

---

## Problem Statement

Many users struggle with:

- Workout inconsistency
- Lack of motivation
- Difficulty understanding fitness progress
- Confusion about daily calorie requirements
- Confusion about daily protein requirements
- Difficulty knowing which foods can help reach protein goals
- Overly complicated fitness applications

ApexMuscle addresses these challenges by combining fitness calculators, nutrition guidance, workout plans, profile management, and a simple user interface in one application.

---

## Main Features

### User Authentication

- User registration
- User login
- Firebase Authentication
- Authentication state management
- Logout

### User Profile

- Name
- Age
- Weight
- Height
- Fitness goal
- Starting weight
- BMI calculation
- Profile data persistence

### Fitness Calculators

- BMI Calculator
- Daily Protein Requirement Calculator
- Daily Calorie Requirement Calculator

### Nutrition

- Protein Foods
- Daily Protein Plan
- Hydration Guide
- Protein intake guidance
- Protein food recommendations

### Workout Plans

- Beginner Workouts
- Intermediate Workouts
- Advanced Workouts
- Muscle-group workout categories
- Exercise sets
- Exercise repetitions
- Rest-time information
- Individual exercise images

### Premium Workouts

- Premium workout section
- Demo premium unlock
- Advanced workout access after unlocking

### Settings

- Notifications setting
- Dark Mode
- About ApexMuscle
- App version
- Logout

---

## Technology

- Swift
- SwiftUI
- Xcode
- Firebase Authentication
- UserDefaults
- Codable
- Git
- GitHub

---

## Architecture

ApexMuscle is organized using the MVVM architecture.


ApexMuscle
│
├── Models
│   ├── UserProfile.swift
│   ├── WorkoutModel.swift
│   └── WorkoutData.swift
│
├── ViewModels
│   └── ProfileStore.swift
│
└── Views
    ├── Authentication
    ├── Calculators
    ├── Home
    ├── Nutrition
    ├── Payment
    ├── Profile
    ├── Settings
    ├── SplashScreen
    └── Workouts
Model

The Models contain the application’s data.

Examples include:

* UserProfile
* Workout models
* Workout data

ViewModel

ProfileStore manages the user’s profile information.

It:

* Holds profile data
* Publishes profile changes
* Saves profile information
* Loads saved profile information

Views

SwiftUI Views provide the application’s user interface and allow users to interact with the different features.

⸻

Data Persistence

ApexMuscle uses Codable and UserDefaults to save the user’s profile information locally.

This allows profile information to remain available when the application is closed and reopened.

⸻

Authentication

ApexMuscle uses Firebase Authentication for user account management.

Users can:

1. Create an account
2. Log in
3. Use the application
4. Log out

The application also monitors the user’s authentication state to determine whether the login screen or main application should be displayed.

⸻

Dark Mode

ApexMuscle includes a Dark Mode setting.

The user’s Dark Mode preference is stored using @AppStorage, allowing the application to switch between Light Mode and Dark Mode.

⸻

Project Structure

The project is organized into separate areas for:

* Models
* ViewModels
* Views
* Authentication
* Calculators
* Nutrition
* Workouts
* Profile
* Payment
* Settings
* Splash Screen

This organization makes the project easier to understand and maintain.

⸻

Project Status

Completed Mobile Capstone Project

⸻

Future Improvements

Possible future improvements include:

* Workout history tracking
* Exercise alternatives
* Progress charts
* Workout streaks
* Community challenges
* Additional nutrition features
* More advanced workout programs

⸻

Developer

Syed Fahad Rasheed
