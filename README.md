# SmartQuiz — Flutter Quiz Learning App (Web + Mobile)

A responsive Quiz Learning Application built with Flutter that runs on both **Web and Mobile**, developed as part of a senior Flutter coding assessment.

The app demonstrates:

- Clean architecture (MVC-style structure)
- State management using **Provider**
- Routing using **GoRouter**
- Dependency injection using **GetIt**
- Real API integration with **Open Trivia DB**
- Responsive UI for Web and Mobile
- Quiz gameplay with timer, feedback, and results
- Modular widgets and reusable components

---

## Features

### Authentication (Login)
- Email + Password login  
- Valid credentials only:  

- Invalid login shows: **"Invalid email, please try again"**
- Session is kept in memory for app lifecycle

### Main Tabs
The app contains three main tabs:

#### Profile Tab
- Displays:
- User image (URL)
- Name
- Email
- Rank
- Score  
- Logout button that clears session and returns to login screen

#### Home Tab
- Shows:
- User avatar, name, rank, and score
- List of quiz categories (education-related only)
- On selecting a category:
- Fetches 10 questions from **Open Trivia DB**
- Shows 3-second countdown animation
- Starts quiz with 60 seconds per question

#### Quiz Screen
- Top progress: **Question 3/10 → 30%**
- Bottom progress: **Time left bar (60 seconds)**
- Immediate feedback:
- Correct answer → green border
- Wrong answer → red border on selected option + green on correct
- After 1 second, moves to next question automatically

#### Timeout Behavior
If time expires:
- Shows **“Incorrect”**
- Still highlights the correct answer in green

#### Results Screen
- Shows:
- Total questions
- Correct answers
- Earned score  
- Returns to Home tab

#### Ranking Tab
- Displays top 10 users from mock JSON
- Highlights the currently logged-in user

---


## Project Structure

```bash
lib/
│
├── main.dart
├── app.dart
│
├── dependencies/
│   └── injection_container.dart
│
├── api/
│   ├── api_http_requests.dart
│   ├── api_urls.dart
│   └── api_exceptions.dart
│
├── constants/
│   ├── app_colors.dart
│   ├── app_images.dart
│   └── app_text.dart
│
├── extensions/
│   ├── form_extensions.dart
│   └── responsive_extensions.dart
│
├── helpers/
│   └── shared_helpers.dart
│
├── services/
│   ├── router_service.dart
│   ├── app_notifier_service.dart
│   └── debouncer_service.dart
│
├── models/
│   ├── user_model.dart
│   ├── category_model.dart
│   ├── question_model.dart
│   ├── quiz_result_model.dart
│   └── ranking_user_model.dart
│
├── controllers/
│   ├── authentication_controller.dart
│   ├── home_controller.dart
│   ├── quiz_controller.dart
│   └── ranking_controller.dart
│
├── theme/
│   └── native_theme.dart
│
├── views/
│   ├── authentication/
│   │   └── login_view.dart
│   │
│   ├── shell/
│   │   └── shell_view.dart
│   │
│   ├── home/
│   │   └── home_view.dart
│   │
│   ├── profile/
│   │   └── profile_view.dart
│   │
│   ├── ranking/
│   │   └── ranking_view.dart
│   │
│   └── quiz/
│       ├── countdown_view.dart
│       ├── quiz_view.dart
│       └── result_view.dart
│
└── widgets/
    ├── scaffold_widget.dart
    ├── text_widget.dart
    ├── text_field_widget.dart
    ├── text_formfield_widget.dart
    ├── elevated_button_widget.dart
    └── inkwell_widget.dart
```
---

## Tech Stack

| Feature | Technology |
|--------|------------|
| Framework | Flutter |
| State Management | Provider |
| Routing | GoRouter |
| Dependency Injection | GetIt |
| Networking | Dio |
| Quiz API | Open Trivia DB |
| UI Responsiveness | MediaQuery |
| Platform | Web + Mobile |

---

## API Used

I fetched quiz data from: https://opentdb.com/api.php?amount=10&category=9&difficulty=easy&type=multiple

---

## How to Run the Project

### Run on Mobile (Android / iOS)
flutter pub get
flutter run


### Run on Web
flutter pub get
flutter run -d chrome --web-browser-flag="--disable-web-security" --web-browser-flag="--user-data-dir=/tmp/flutter_chrome"


> Note: The `--disable-web-security` flag is used **only for local development** to avoid CORS issues when calling the Open Trivia DB API from Flutter Web.  
> This flag **must not** be used for production deployment.
