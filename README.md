# Mobile App Development Assignments

**Student:** Raqeeb Ahmed Khan  
**Student ID:** SE-221041

This repository contains a Flutter mobile application completed for three Mobile App Development assignments.

## Assignment 1 - Authentication and Navigation

Branch: `main`

Implemented features:

- Registration screen with first name, last name, email, gender, password, and confirm password fields
- Real-time validation with a reusable `Validators` class
- Secure password validation with minimum length, uppercase letter, and special character checks
- Disabled registration button until the form is valid
- Login screen with email validation, password visibility toggle, and remember-me checkbox
- Session persistence using `SharedPreferences`
- Dashboard screen showing user name, avatar placeholder, subject list, and logout
- Subject detail screen with header, banner placeholder, course overview, and schedule
- Enums for gender, authentication state, and view state
- Controller and service layers separated from UI

## Assignment 2 - REST API CRUD Integration

Branch: `feature/course-api-integration`

API used: [JSONPlaceholder](https://jsonplaceholder.typicode.com/)  
Documentation followed: [JSONPlaceholder Guide](https://jsonplaceholder.typicode.com/guide)

Implemented CRUD features:

- Fetch courses using GET `/posts`
- Add courses using POST `/posts`
- Update courses using PUT `/posts/{id}`
- Delete courses using DELETE `/posts/{id}`
- Course list displays ID, title, and description
- Loading, success, error, and empty states
- Confirmation dialog before deleting
- Separate API service layer for HTTP requests

## Assignment 3 - Offline Support and State Management

Branch: `feature/offline-cache-and-state-manangement`

Tools and packages used:

- `provider` for state management
- `http` for REST API calls
- `shared_preferences` for local persistence and offline cache

Architecture:

```text
UI -> Provider Controllers -> Repository -> API Service -> Local Storage
```

Offline and state management approach:

- The API service only performs HTTP requests.
- The repository fetches fresh course data from JSONPlaceholder when available.
- After a successful API fetch, course data is saved locally.
- If API loading fails, cached course data is loaded from local storage.
- Provider controllers manage loading, success, error, and empty states.
- Add, update, and delete operations use optimistic UI updates and rollback if the API request fails.

UX improvements:

- Pull-to-refresh for courses
- Search/filter for courses
- Empty state UI
- Improved loading and error feedback

## Screenshots

| Registration | Login | Dashboard |
| --- | --- | --- |
| ![Registration](docs/screenshots/registration.svg) | ![Login](docs/screenshots/login.svg) | ![Dashboard](docs/screenshots/dashboard.svg) |

| Course CRUD | Course Form | Subject Detail |
| --- | --- | --- |
| ![Course CRUD](docs/screenshots/course-crud.svg) | ![Course Form](docs/screenshots/course-form.svg) | ![Subject Detail](docs/screenshots/subject-detail.svg) |

## Run Locally

```bash
flutter pub get
flutter run
```
