# NMU Dental Hospital – Mobile App

[![CI](https://github.com/AbdElRahman927/nmu-dental-hospital-app/actions/workflows/ci.yml/badge.svg)](https://github.com/AbdElRahman927/nmu-dental-hospital-app/actions/workflows/ci.yml)
![Flutter](https://img.shields.io/badge/Flutter-3.38-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.7+-0175C2?logo=dart)

A Flutter app for the dental teaching hospital at **New Mansoura University (NMU)**.
It gives four kinds of users their own experience in one app:

- **Admins** manage doctors, students, patients and appointments.
- **Doctors** run their clinic schedule and supervise dental students.
- **Students** follow their assigned patients and cases.
- **Patients** book appointments and see their prescriptions and diagnoses.

Built as a graduation project (2026). I was responsible for the **mobile application**.
The backend was a separate part of the team project.

## Screenshots

| Login | Doctor dashboard | Admin menu | Appointments |
|:---:|:---:|:---:|:---:|
| <img src="docs/screenshots/login.png" width="200"> | <img src="docs/screenshots/doctor_dashboard.png" width="200"> | <img src="docs/screenshots/admin_drawer.png" width="200"> | <img src="docs/screenshots/appointments.png" width="200"> |

| Doctors | Patient home | Prescriptions | AI assistant |
|:---:|:---:|:---:|:---:|
| <img src="docs/screenshots/doctors.png" width="200"> | <img src="docs/screenshots/patient_home.png" width="200"> | <img src="docs/screenshots/prescriptions.png" width="200"> | <img src="docs/screenshots/ai_chat.png" width="200"> |

## Features

**All roles**
- Role-based login with a persisted session (the app reopens on the right dashboard)
- Role-specific dashboard, side menu, profile, notifications and settings
- AI assistant chat screen with suggested prompts per role (UI ready for an API)

**Admin**
- Doctors, students, patients and appointments lists with search, status filters and summary stats
- Detail bottom sheets and full profile pages for each record

**Doctor**
- Today's clinic schedule, pending student cases and supervised students
- Patients and appointments views

**Student**
- Assigned patients and appointments

**Patient**
- Self-registration
- Book an appointment (doctor, date, time slot, notes)
- My appointments, prescriptions and diagnoses with detail sheets

## Try it

The app runs on mock data, so you can log in with any of these demo accounts
(password `12345678` for all of them):

| Role | Email |
|---|---|
| Admin | `admin@gmail.com` |
| Doctor | `doctor@gmail.com` |
| Student | `student@gmail.com` |
| Patient | `patient@gmail.com` |

## Getting started

Requires Flutter 3.38 or newer.

```bash
flutter pub get
flutter run          # on an emulator, a device, or -d chrome
```

Run the checks that CI runs on every push:

```bash
dart format --output=none --set-exit-if-changed lib test
flutter analyze
flutter test
```

## Project structure

```
lib/
├── main.dart                  # Startup: restores the session and opens the right home screen
├── auth/
│   ├── main_auth/             # Login, session storage, roles, demo accounts, role-based drawer
│   └── patient_auth/          # Patient registration
├── users/                     # Screens that belong to one role
│   ├── admin/
│   ├── doctor/
│   ├── student/
│   └── patient/               # Home, booking, appointments, prescriptions, diagnoses, settings
├── screens/                   # Screens shared by several roles
│   ├── appointments/
│   ├── doctors/
│   ├── patients/
│   ├── students/
│   ├── chat_bot/              # AI assistant (controller, models, widgets)
│   └── data/                  # Mock data used until the backend is connected
└── widgets/
    ├── common/                # Reusable cards, banners and rows
    └── dashboard/             # Dashboard widgets per role
test/                          # Unit and widget tests
```

## Tech stack

- **Flutter / Dart** (Material 3)
- **shared_preferences** for the login session
- **intl** for date formatting
- **flutter_test** for unit and widget tests, **GitHub Actions** for CI

## Project status

The mobile UI is complete for all four roles and runs on realistic mock data.
Connecting it to the team's backend API was not part of the final delivery,
so login uses demo accounts and actions such as booking or registering are not saved.

Next steps if development continues:

- Add a repository layer (`ApiRepository` / `MockRepository`) so screens don't read mock data directly
- Connect authentication and data to the backend API, with loading and error states
- Store tokens with `flutter_secure_storage` instead of `shared_preferences`
- Move colors and text styles into a shared app theme
- Connect the AI assistant to a backend endpoint
