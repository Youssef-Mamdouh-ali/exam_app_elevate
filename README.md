# Exam App

A Flutter exam app: browse subjects, take timed exams, get your score, and review your answers later, even from local storage. Built with a feature-based Clean Architecture and Cubit.

## Features

**Authentication**
- Sign up and login with form validation
- "Remember me": the token is kept in secure storage, and a splash screen routes you to Home or Login
- Forgot password flow: email → verification code → new password *(mocked, see [Notes](#notes))*

**Exams**
- Browse and search subjects
- List the exams of a subject and read the instructions before starting
- Single-choice and multiple-choice questions
- Countdown timer with automatic submission on time out
- Score screen with a correct / incorrect chart, plus "Start again"

**Results**
- Finished exams are saved locally with Hive CE (latest attempt per exam)
- Results list grouped by subject, updated automatically
- Review your answers for any saved exam

**Profile**
- View and edit profile data
- Change password

## Screenshots

### Authentication
<table>
  <tr>
    <td align="center"><img src="screens/Login.png" width="200" alt="Login"/><br/><sub>Login</sub></td>
    <td align="center"><img src="screens/Login%20%28Email%20error%29.png" width="200" alt="Login (Email error)"/><br/><sub>Login (Email error)</sub></td>
    <td align="center"><img src="screens/Sign%20up.png" width="200" alt="Sign up"/><br/><sub>Sign up</sub></td>
    <td align="center"><img src="screens/Sign%20up%20%28Email%20error%29.png" width="200" alt="Sign up (Email error)"/><br/><sub>Sign up (Email error)</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="screens/Forget%20password.png" width="200" alt="Forget password"/><br/><sub>Forget password</sub></td>
    <td align="center"><img src="screens/Forget%20password%20%28Email%20error%29.png" width="200" alt="Forget password (Email error)"/><br/><sub>Forget password (Email error)</sub></td>
    <td align="center"><img src="screens/Verification%20code.png" width="200" alt="Verification code"/><br/><sub>Verification code</sub></td>
    <td align="center"><img src="screens/Verification%20code%20error.png" width="200" alt="Verification code error"/><br/><sub>Verification code error</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="screens/Reset%20password.png" width="200" alt="Reset password"/><br/><sub>Reset password</sub></td>
  </tr>
</table>

### Exam flow
<table>
  <tr>
    <td align="center"><img src="screens/Explore.png" width="200" alt="Explore"/><br/><sub>Explore</sub></td>
    <td align="center"><img src="screens/Start%20exam.png" width="200" alt="Start exam"/><br/><sub>Start exam</sub></td>
    <td align="center"><img src="screens/Exam%201.png" width="200" alt="Exam 1"/><br/><sub>Exam 1</sub></td>
    <td align="center"><img src="screens/Exam%202.png" width="200" alt="Exam 2"/><br/><sub>Exam 2</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="screens/Exam%203.png" width="200" alt="Exam 3"/><br/><sub>Exam 3</sub></td>
    <td align="center"><img src="screens/Exam%204.png" width="200" alt="Exam 4"/><br/><sub>Exam 4</sub></td>
    <td align="center"><img src="screens/Exam%205.png" width="200" alt="Exam 5"/><br/><sub>Exam 5</sub></td>
    <td align="center"><img src="screens/Exam%206.png" width="200" alt="Exam 6"/><br/><sub>Exam 6</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="screens/Time%20out.png" width="200" alt="Time out"/><br/><sub>Time out</sub></td>
    <td align="center"><img src="screens/Score.png" width="200" alt="Score"/><br/><sub>Score</sub></td>
    <td align="center"><img src="screens/Answers.png" width="200" alt="Answers"/><br/><sub>Answers</sub></td>
  </tr>
</table>

### Profile
<table>
  <tr>
    <td align="center"><img src="screens/Profile%20%281%29.png" width="200" alt="Profile 1"/><br/><sub>Profile 1</sub></td>
    <td align="center"><img src="screens/Profile%20%282%29.png" width="200" alt="Profile 2"/><br/><sub>Profile 2</sub></td>
    <td align="center"><img src="screens/Profile%20%283%29.png" width="200" alt="Profile 3"/><br/><sub>Profile 3</sub></td>
  </tr>
</table>

## Tech Stack

| Purpose | Package |
|---|---|
| State management | `flutter_bloc` (Cubit), `equatable` |
| Dependency injection | `get_it`, `injectable` |
| Networking | `dio`, `retrofit`, `json_annotation` |
| Routing | `go_router` |
| Local storage | `hive_ce`, `hive_ce_flutter` |
| Secure storage | `flutter_secure_storage` |
| UI | `cached_network_image`, `pinput` |

## Architecture

Each feature is split into three layers:

- **Presentation:** views, widgets and Cubits. The UI sends events to the Cubit and rebuilds from its state.
- **Domain:** entities, repository contracts and use cases.
- **Data:** API clients, models, data sources and repository implementations.

```
Splash / View → Cubit → Use Case → Repository → Data Source → API / Local storage
```

Some simple flows (such as splash) call the repository directly. API and storage calls are wrapped in a `BaseResponse` (success or error), and an `AuthInterceptor` adds the token to requests.

```
lib/
├── configure/          # DI, Dio, Hive, secure storage, base state and response
├── core/               # constants, theme, router, errors, validators
├── features/
│   ├── auth/           # login, register, forgot password
│   ├── exam/           # explore, subject exams, questions, score
│   ├── result/         # saved attempts and answers review
│   ├── profile/        # edit profile, change password
│   └── splash/
├── layout_view.dart    # bottom navigation (Explore, Result, Profile)
└── main.dart
```

## Getting Started

### Prerequisites
- Flutter SDK with Dart 3.7 or newer
- An Android emulator, iOS simulator or physical device

### Installation

```bash
git clone <repository-url>
cd exam_app_elevate
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

## API

Base URL: `https://exam.elevateegy.com/api/v1/`

| Area | Endpoints |
|---|---|
| Auth | `auth/signin`, `auth/signup` |
| Profile | `auth/profileData`, `auth/editProfile`, `auth/changePassword` |
| Exams | `subjects`, `exams`, `questions`, `questions/check` |

## Notes

The forgot password flow currently runs on a fake data source in the `dev` environment, so it does not change the real account password. Test values:

| Field | Value |
|---|---|
| Email | `demo@gmail.com` |
| Verification code | `123456` |

There is no `prod` implementation of this data source yet.

## Author

**Youssef Mamdouh**, Flutter Developer