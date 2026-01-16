# MovieMania

MovieMania is a **production‑grade Flutter movie discovery application** built with **Clean Architecture** and **Riverpod**. The project demonstrates how to structure a scalable, testable, and maintainable Flutter codebase while consuming a remote movie API (e.g. TMDB‑style APIs).

The app allows users to browse movies, view detailed information, explore cast and crew, and manage asynchronous data states cleanly and predictably.

---

## ✨ Features

* Browse popular and trending movies
* View detailed movie information

    * Overview
    * Genres
    * Runtime
    * Ratings
* View movie credits

    * Cast
    * Crew
* Robust error handling and loading states
* Immutable data models using Freezed
* JSON serialization with json_serializable
* Strong separation of concerns using Clean Architecture

---

## 🏗 Architecture Overview

MovieMania follows **Clean Architecture**, separating the app into clear layers:

```
lib/
├── core/          # Shared utilities, errors, constants
├── data/          # Data sources, DTOs, repositories implementations
├── domain/        # Business logic (entities, repositories, use cases)
├── presentation/ # UI, Riverpod providers, pages, widgets
```

### 1. Domain Layer (Business Rules)

* **Entities** – Plain Dart objects (e.g. `MovieDetails`, `CastMember`)
* **Repositories (abstract)** – Contracts the data layer must implement
* **Use Cases** – Single‑responsibility classes (e.g. `GetMovieDetails`)

This layer:

* Has **no dependency on Flutter**
* Has **no dependency on Riverpod**
* Is fully testable

---

### 2. Data Layer (Implementation Details)

* **Models** (`freezed` + `json_serializable`)
* **Remote data sources** (API clients)
* **Repository implementations**

Responsibilities:

* Convert JSON → Models → Domain Entities
* Handle API and data mapping concerns

Example:

```dart
GenreModel → Genre (Entity)
```

---

### 3. Presentation Layer (UI & State)

* Flutter UI widgets
* Riverpod providers
* Async state handling (`AsyncValue`)

Riverpod is used with:

* `@riverpod` code generation
* Family providers for parameterized data (e.g. movie ID)

Example:

```dart
movieDetailsProvider(movieId)
```

Each movie gets:

* Its own state
* Its own cache
* Its own lifecycle

---

## 🔄 State Management

MovieMania uses **Riverpod (code‑gen)** for:

* Dependency injection
* Async data fetching
* Error & loading state handling
* Provider families

Benefits:

* Compile‑time safety
* No context dependency
* Easy testing

---

## 📦 Tech Stack

* **Flutter** (UI framework)
* **Dart** (language)
* **Riverpod** (state management & DI)
* **Freezed** (immutable models)
* **json_serializable** (JSON parsing)
* **build_runner** (code generation)

---

## 🚀 Getting Started

### Prerequisites

* Flutter SDK (stable)
* Dart SDK (bundled with Flutter)
* Android Studio or VS Code

### Setup

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

---

## 🧪 Code Generation

This project relies heavily on generated code.

Whenever you modify:

* Freezed models
* Riverpod providers

Run:

```bash
dart run build_runner build --delete-conflicting-outputs
```

---

## 🎯 Project Goals

MovieMania is designed to:

* Serve as a **reference Clean Architecture Flutter project**
* Demonstrate **real‑world Riverpod usage**
* Show best practices for:

    * Feature‑based architecture
    * Use case driven design
    * Scalable state management

---

## 📌 Notes

* The project is structured for **growth and maintainability**, not quick demos
* Architecture decisions prioritize clarity and testability
* Suitable for mid‑to‑large Flutter applications

---

## 🧠 Ideal For

* Flutter developers learning Clean Architecture
* Teams building production Flutter apps
* Developers transitioning from MVC/MVVM to Clean Architecture
* Riverpod users seeking real‑world examples

---

## 📄 License

This project is for educational and internal use. Modify and adapt as needed.

---

**MovieMania — clean code, predictable state, scalable Flutter architecture.**
