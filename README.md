# NMU Dental Hospital – Mobile App

[![CI](https://github.com/AbdElRahman927/nmu-dental-hospital-app/actions/workflows/ci.yml/badge.svg)](https://github.com/AbdElRahman927/nmu-dental-hospital-app/actions/workflows/ci.yml)
![Flutter](https://img.shields.io/badge/Flutter-3.38-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.7+-0175C2?logo=dart)

> **Status:** UI complete for all four roles, running on mock data.
> Backend integration was not part of the delivered scope.

A Flutter app for the dental teaching hospital at **New Mansoura University (NMU)**.
The hospital's full system is a web app that only runs on the hospital's local network.
This mobile app is the easy-access companion to it: a read-only dashboard that staff and
students can check from anywhere, plus self-service for patients.

It gives four kinds of users their own experience in one app:

- **Admins** see doctors, students, patients and appointments at a glance.
- **Doctors** follow their clinic schedule and the students they supervise.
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

| Admin dashboard | Student dashboard | Booking | Notifications |
|:---:|:---:|:---:|:---:|
| <img src="docs/screenshots/admin_dashboard.png" width="200"> | <img src="docs/screenshots/student_dashboard.png" width="200"> | <img src="docs/screenshots/booking.png" width="200"> | <img src="docs/screenshots/notifications.png" width="200"> |

## Features

**All roles**
- Role-based login with a persisted session: the app reopens on the right home screen
- A home dashboard per role, with a time-of-day greeting, overview tiles that open the
  matching list, and today's schedule
- Notifications with an unread badge on the bell, category filters and "Mark all read"
- Pull to refresh on every dashboard and list
- Instant search with a clear button, status filters, and friendly empty states when
  nothing matches
- Profile, settings and help screens, and sign-out with a confirmation step
- AI assistant chat with suggested prompts for each role (UI ready for an API)
- One consistent design across roles: a shared theme and shared components for app bars,
  menus, cards, lists and forms
- Runs on phones, tablets and the web; in a wide window the app keeps its phone layout,
  centered on the screen

**Admin**
- Hospital overview: doctors, students, patients and today's appointments
- Doctors, students, patients and appointments lists with search, filters and summary stats
- Detail sheets and full profile pages for every record

**Doctor**
- Today's clinic with the status of each visit
- Case reports waiting for review from the students they supervise
- Their students with performance scores, plus patients and appointments

**Student**
- Today's schedule, including the patients they treat under supervision
- Clinical requirements progress (fillings, crowns, root canals…)
- Their supervising doctor, patients and appointments

**Patient**
- Self-registration
- Book an appointment in three steps (doctor, date, time slot) with a confirmation;
  the new appointment shows up in "My Appointments"
- Appointments, prescriptions and diagnoses with detail sheets
- Notifications for appointments, results and medication

## Try it

The app runs on mock data, so you can log in with any of these demo accounts
(password `12345678` for all of them):

| Role | Email |
|---|---|
| Admin | `admin@gmail.com` |
| Doctor | `doctor@gmail.com` |
| Student | `student@gmail.com` |
| Patient | `patient@gmail.com` |

The demo data tells one consistent story, set on 8 May 2026: the patient's 10:00 AM
orthodontic follow-up appears in the patient's appointments, in the doctor's clinic and in
the supervised student's schedule.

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
├── theme/                     # App colors and theme: every brand color is defined here
├── utils/                     # Date formatting
├── auth/
│   ├── main_auth/             # Login, sign-out, session storage, roles, demo accounts
│   └── patient_auth/          # Patient registration
├── users/                     # What is specific to one role: its menu items, dashboard,
│   ├── admin/                 #   settings options, notifications and profile data
│   ├── doctor/
│   ├── student/
│   └── patient/               # Plus home, booking, appointments, prescriptions, diagnoses
├── screens/                   # Screens shared by several roles
│   ├── appointments/
│   ├── doctors/
│   ├── patients/
│   ├── students/
│   ├── notifications/         # One notifications screen, filled with each role's data
│   ├── chat_bot/              # AI assistant (controller, models, widgets)
│   └── data/                  # Mock data, plus the signed-in demo users' schedules
└── widgets/                   # Reusable building blocks shared by all roles
    ├── common/                # App bar, search field, empty state, pull to refresh, banners
    ├── drawer/                # Side menu: each role only lists its own items
    ├── settings/              # Settings banner, sections, tiles and switches
    ├── profile/               # Profile header, badges, stat cards and info rows
    └── dashboard/             # Overview tiles, notification bell, section cards, schedule rows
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
so login uses demo accounts, new bookings last until the app is closed, and
registrations are not saved. Some buttons (such as "Forgot Password" and the settings
options) are placeholders that show the intended design.

Next steps if development continues:

- Add a repository layer (`ApiRepository` / `MockRepository`) so screens don't read mock data directly
- Connect authentication and data to the backend API, with loading and error states
- Store tokens with `flutter_secure_storage` instead of `shared_preferences`
- Connect the AI assistant to a backend endpoint
