# Rise Sleep Tracker Clone

> **Track your sleep. Pay off your debt. Feel energized.**

A production-grade Flutter mobile application that helps users optimize their sleep through intelligent tracking, debt management, and personalized insights. Built with Clean Architecture, Riverpod state management, and Supabase backend.

[![Flutter Version](https://img.shields.io/badge/Flutter-3.16.0+-blue.svg)](https://flutter.dev/)
[![Dart Version](https://img.shields.io/badge/Dart-3.2.0+-blue.svg)](https://dart.dev/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](CONTRIBUTING.md)

---

## 📱 About

Rise Sleep Tracker Clone is a feature-rich mobile application inspired by the popular [Rise Sleep Tracker](https://apps.apple.com/us/app/rise-sleep-tracker/id1453884781). It combines sleep science with modern technology to help users:

- **Track Sleep Patterns**: Log sleep times with quality ratings and notes
- **Monitor Sleep Debt**: Visualize cumulative debt and receive actionable insights
- **Predict Energy Levels**: See your predicted energy curve throughout the day
- **Get Personalized Insights**: AI-powered recommendations based on your sleep patterns
- **Access Better Sleep Tools**: Curated audio library, breathing exercises, and wind-down routines
- **Sync Across Devices**: Real-time synchronization with offline-first architecture

The app uses a dual-theme design system (Light/Dark mode) with a minimalist, accessible interface that puts user experience first.

---

## ✨ Features

### Core Sleep Tracking
- **Manual Entry**: Log bed time, wake time, quality rating (1-5 stars), and notes
- **Smart Detection**: Optional sleep detection using device sensors (Phase 2)
- **Audio Notes**: Voice recordings for detailed sleep notes
- **Mood Tracking**: Log how you feel upon waking

### Sleep Debt Management
- **Real-time Calculation**: Track cumulative sleep debt with daily granularity
- **Visual Dashboard**: Charts showing debt trends over 7, 30, and 90 days
- **Baseline Customization**: Set your ideal sleep need (default 8 hours)
- **Historical Analysis**: View debt patterns and recovery periods

### Energy Predictions
- **Daily Energy Curve**: Visualization of predicted energy levels based on sleep data
- **Peak Times**: Identify optimal times for focus work and rest
- **Circadian Rhythm**: Align activities with your natural energy rhythm
- **Contextual Recommendations**: Suggestions based on current energy level

### Insights & Recommendations
- **AI-Powered Analysis**: Machine learning algorithms detect patterns
- **Personalized Tips**: Actionable recommendations based on your data
- **Trend Detection**: Identify improving or declining sleep quality
- **Goal Tracking**: Monitor progress toward sleep consistency goals

### Better Sleep Tools
- **Audio Library**: Curated sounds, white noise, and guided meditations
- **Breathing Exercises**: 4-7-8 technique and box breathing
- **Wind-Down Routine**: Customizable pre-sleep checklist
- **Sleep Education**: Articles and tips from sleep science

### User Experience
- **Dual Theme**: Beautiful light and dark modes with smooth transitions
- **Offline-First**: Full functionality without internet connection
- **Cross-Platform**: Native iOS and Android apps from single codebase
- **Accessible Design**: WCAG 2.1 AA compliant, screen reader support

For detailed feature specifications, see **[FEATURE_SPECIFICATIONS.md](./FEATURE_SPECIFICATIONS.md)**.

---

## 🛠️ Tech Stack

### Frontend
- **Flutter** 3.16.0+ - Cross-platform UI framework
- **Dart** 3.2.0+ - Programming language
- **Riverpod** 2.x - State management with dependency injection
- **go_router** 13.0.0+ - Type-safe navigation
- **fl_chart** 0.66.0+ - Beautiful charts and graphs
- **sqflite** 2.3.0+ - Local SQLite database
- **flutter_secure_storage** - Encrypted credential storage

### Backend
- **Supabase** - Complete backend platform
  - **PostgreSQL** - Primary database with 5 core tables
  - **Auth** - Email/password + OAuth (Google, Apple)
  - **Storage** - File storage for avatars and audio notes
  - **Edge Functions** - Serverless Deno functions (AI insights, sleep scoring)
  - **Realtime** - WebSocket-based multi-device synchronization

### Architecture
- **Pattern**: Clean Architecture + Feature-First organization
- **Layers**: Presentation → Domain → Data → Infrastructure
- **State Management**: Riverpod with 5 provider types
- **Data Strategy**: Offline-first with background sync queue
- **Security**: Row-Level Security (RLS), JWT tokens, encrypted storage

### Testing
- **Unit Tests**: Domain and data layers (target 90% coverage)
- **Widget Tests**: UI components (target 80% coverage)
- **Integration Tests**: End-to-end user flows
- **Test Framework**: Flutter test package + Mockito

### DevOps
- **CI/CD**: GitHub Actions (automated testing, building, deployment)
- **Code Quality**: flutter_lints, strict analysis options
- **Deployment**: App Store Connect (iOS), Google Play Console (Android)

For complete architecture details, see **[TECHNICAL_ARCHITECTURE.md](./TECHNICAL_ARCHITECTURE.md)** and **[API_DESIGN.md](./API_DESIGN.md)**.

---

## 📋 Prerequisites

Before you begin, ensure you have the following installed:

### Required
- **Flutter SDK** 3.16.0 or higher ([Install Flutter](https://docs.flutter.dev/get-started/install))
- **Dart SDK** 3.2.0 or higher (included with Flutter)
- **Node.js** 18+ ([Download Node.js](https://nodejs.org/))
- **Supabase CLI** ([Install Supabase CLI](https://supabase.com/docs/guides/cli))
- **Git** for version control

### Platform-Specific

**iOS Development:**
- macOS (required for iOS development)
- **Xcode** 15.0 or higher
- **CocoaPods** 1.11.0 or higher
- **iOS Simulator** or physical device (iOS 12.0+)

**Android Development:**
- **Android Studio** 2023.1.1 or higher
- **Android SDK** API Level 21+ (Android 5.0 Lollipop)
- **JDK** 17 or higher
- **Android Emulator** or physical device

### Optional
- **VS Code** with Flutter and Dart extensions (recommended IDE)
- **Docker** for local Supabase development
- **lcov** for coverage report generation

---

## 🚀 Quick Start

Get the app running locally in 5 steps:

### 1. Clone the Repository

```bash
git clone https://github.com/your-org/sleep-tracker.git
cd sleep-tracker
```

### 2. Setup Supabase Backend

```bash
# Login to Supabase
supabase login

# Initialize Supabase project
supabase init

# Start local Supabase instance (requires Docker)
supabase start

# Apply database migrations
supabase db push

# Deploy Edge Functions
cd supabase/functions
supabase functions deploy calculate-insights
supabase functions deploy generate-sleep-score
cd ../..
```

**Note**: After `supabase start`, copy the credentials (API URL, anon key, service role key) for the next step.

### 3. Configure Environment

```bash
# Copy environment template
cp .env.example .env

# Edit .env with your Supabase credentials
# SUPABASE_URL=your-project-url
# SUPABASE_ANON_KEY=your-anon-key
```

### 4. Install Flutter Dependencies

```bash
# Get all packages
flutter pub get

# Run code generation for Riverpod and JSON serialization
flutter pub run build_runner build --delete-conflicting-outputs
```

### 5. Run the App

```bash
# Run on connected device or simulator
flutter run

# Or specify platform
flutter run -d ios          # iOS simulator
flutter run -d android      # Android emulator
flutter run -d chrome       # Web browser (for testing only)
```

The app should now be running! Default credentials for testing (if using seeded data):
- Email: `test@sleeptracker.com`
- Password: `Test1234!`

For detailed setup instructions, see **[ROADMAP.md](./ROADMAP.md)** - Phase 1.

---

## 📁 Project Structure

```
sleep_tracker/
├── .github/
│   └── workflows/
│       └── ci.yml                  # GitHub Actions CI/CD pipeline
├── PROJECT_OVERVIEW.md             # Executive summary (5,500 words)
├── BRAINSTORMING_SESSION.md        # Design decisions (12,000 words)
├── FEATURE_SPECIFICATIONS.md       # Feature details (18,500 words)
├── ROADMAP.md                      # 6-month timeline (7,200 words)
├── UI_UX_DESIGN.md                 # Design system (18,000 words)
├── TECHNICAL_ARCHITECTURE.md       # Architecture guide (23,000 words)
├── API_DESIGN.md                   # Backend spec (15,000 words)
├── PROJECT_STATUS.md               # Current implementation progress
├── phase-1-foundation.md           # Phase 1 sprint tasks
├── phase-2-sleep-tracking.md       # Phase 2 sprint tasks
├── phase-3-ai-algorithms.md        # Phase 3 sprint tasks
├── phase-4-circadian-rhythm.md     # Phase 4 sprint tasks
├── phase-5-recommendations.md      # Phase 5 sprint tasks
├── phase-6-polish-launch.md        # Phase 6 sprint tasks
├── lib/                            # Flutter application code
│   ├── core/                       # Core business logic
│   │   ├── domain/                 # Entities, use cases, repositories (interfaces)
│   │   ├── data/                   # Repository implementations, DTOs, data sources
│   │   └── providers/              # Riverpod provider definitions
│   ├── features/                   # Feature modules (feature-first)
│   │   ├── sleep_log/              # Sleep logging feature
│   │   ├── sleep_debt/             # Sleep debt tracking
│   │   ├── energy/                 # Energy predictions
│   │   ├── insights/               # AI insights
│   │   ├── audio_library/          # Better sleep tools
│   │   ├── auth/                   # Authentication
│   │   ├── onboarding/             # User onboarding
│   │   └── settings/               # App settings
│   ├── services/                   # Cross-cutting services
│   │   ├── database/               # SQLite service
│   │   ├── supabase/               # Supabase client
│   │   ├── sync/                   # Background sync service
│   │   ├── notifications/          # Local notifications
│   │   └── analytics/              # Analytics service
│   ├── theme/                      # Theme system
│   │   ├── light_theme.dart        # Light mode theme
│   │   ├── dark_theme.dart         # Dark mode theme
│   │   └── theme_extensions.dart   # Custom theme data
│   ├── components/                 # Shared widgets
│   │   ├── buttons/
│   │   ├── cards/
│   │   ├── charts/
│   │   └── inputs/
│   ├── utils/                      # Utility functions
│   │   ├── constants.dart
│   │   ├── validators.dart
│   │   └── formatters.dart
│   └── main.dart                   # App entry point
├── supabase/                       # Supabase configuration
│   ├── config.toml                 # Supabase project config
│   ├── migrations/                 # Database migrations
│   │   └── 001_initial_schema.sql  # Initial schema with RLS policies
│   └── functions/                  # Edge Functions (Deno)
│       ├── calculate-insights/     # AI insights generation
│       │   └── index.ts
│       └── generate-sleep-score/   # Sleep score calculation
│           └── index.ts
├── test/                           # Test files (mirrors lib/ structure)
│   ├── core/
│   ├── features/
│   └── integration_test/
├── assets/                         # Static assets
│   ├── images/
│   ├── icons/
│   └── audio/
├── .env.example                    # Environment variables template
├── .gitignore
├── analysis_options.yaml           # Dart analysis configuration
├── pubspec.yaml                    # Flutter dependencies
└── README.md                       # This file
```

**Key Directories:**

- **`lib/core/`**: Contains domain logic (entities, use cases) and data layer (repositories, DTOs)
- **`lib/features/`**: Feature modules organized by domain concept (sleep_log, sleep_debt, etc.)
- **`supabase/migrations/`**: SQL migration files for database schema
- **`supabase/functions/`**: Serverless Edge Functions written in Deno/TypeScript
- **`test/`**: All test files following the same structure as `lib/`

---

## 📚 Documentation

This project includes comprehensive documentation (99,200+ words total):

### Planning & Requirements
- **[PROJECT_OVERVIEW.md](./PROJECT_OVERVIEW.md)** (5,500 words)
  - Executive summary
  - Vision and goals
  - Success metrics
  - Stakeholder requirements

- **[BRAINSTORMING_SESSION.md](./BRAINSTORMING_SESSION.md)** (12,000 words)
  - All design decisions and Q&A
  - Feature prioritization rationale
  - Technical trade-offs
  - Alternative approaches considered

- **[FEATURE_SPECIFICATIONS.md](./FEATURE_SPECIFICATIONS.md)** (18,500 words)
  - Detailed feature descriptions
  - User stories and acceptance criteria
  - Screen layouts and user flows
  - Edge cases and error handling

- **[ROADMAP.md](./ROADMAP.md)** (7,200 words)
  - 6-month development timeline
  - Sprint planning (2-week sprints)
  - Milestone definitions
  - Risk mitigation strategies

### Design
- **[UI_UX_DESIGN.md](./UI_UX_DESIGN.md)** (18,000 words)
  - Complete design system
  - Dual theme specifications (Light/Dark)
  - Component library
  - Accessibility guidelines
  - Stitch UI prompts for prototyping

### Technical
- **[TECHNICAL_ARCHITECTURE.md](./TECHNICAL_ARCHITECTURE.md)** (23,000 words)
  - Clean Architecture implementation
  - Riverpod state management patterns
  - Offline-first data synchronization
  - Complete folder structure (50+ files)
  - Code examples (650+ lines of Dart)
  - Testing strategy and CI/CD

- **[API_DESIGN.md](./API_DESIGN.md)** (15,000 words)
  - Complete Supabase backend specification
  - Database schema (5 tables with ERD)
  - Row-Level Security (RLS) policies
  - PostgreSQL functions and triggers
  - Edge Functions (TypeScript code)
  - Storage bucket configuration
  - Real-time subscriptions
  - Migration scripts (500+ lines SQL)

---

## 💻 Development Workflow

### Create a Feature Branch

```bash
# Start from main branch
git checkout main
git pull origin main

# Create feature branch
git checkout -b feature/sleep-log-audio-notes
```

### Follow Clean Architecture

When implementing features, follow this layer structure:

1. **Domain Layer** (`lib/core/domain/`)
   - Define entities (e.g., `SleepLog`)
   - Create use cases (e.g., `CreateSleepLog`)
   - Define repository interfaces

2. **Data Layer** (`lib/core/data/`)
   - Implement repositories
   - Create DTOs for serialization
   - Implement data sources (local SQLite, remote Supabase)

3. **Presentation Layer** (`lib/features/`)
   - Create UI screens and widgets
   - Implement Riverpod controllers
   - Handle user interactions

### Code Generation

```bash
# Run code generation for Riverpod and JSON serialization
flutter pub run build_runner build --delete-conflicting-outputs

# Watch mode (auto-regenerate on file changes)
flutter pub run build_runner watch
```

### Code Quality Checks

```bash
# Run static analysis
flutter analyze

# Fix formatting issues
flutter format lib/ test/

# Check for outdated dependencies
flutter pub outdated
```

### Commit Standards

Follow [Conventional Commits](https://www.conventionalcommits.org/):

```bash
# Examples
git commit -m "feat(sleep-log): add audio note recording"
git commit -m "fix(sync): resolve duplicate entry bug"
git commit -m "docs(readme): update installation steps"
git commit -m "test(debt): add unit tests for calculation"
```

**Commit Types:**
- `feat`: New feature
- `fix`: Bug fix
- `docs`: Documentation changes
- `test`: Adding or updating tests
- `refactor`: Code refactoring
- `perf`: Performance improvements
- `chore`: Build process or tooling changes

### Push and Create Pull Request

```bash
# Push to remote
git push origin feature/sleep-log-audio-notes

# Create PR on GitHub
# Use PR template, link to relevant issue
# Request review from maintainers
```

---

## 🧪 Testing

### Run All Tests

```bash
# Run all unit and widget tests
flutter test

# Run with coverage report
flutter test --coverage

# Run tests in a specific directory
flutter test test/features/sleep_log/

# Run a specific test file
flutter test test/features/sleep_log/domain/usecases/create_sleep_log_test.dart
```

### View Coverage Report

```bash
# Generate HTML coverage report (requires lcov)
genhtml coverage/lcov.info -o coverage/html

# Open in browser
open coverage/html/index.html  # macOS
xdg-open coverage/html/index.html  # Linux
```

**Coverage Targets:**
- **Overall**: 80% minimum
- **Domain Layer**: 90% minimum (pure business logic)
- **Data Layer**: 80% minimum
- **Presentation Layer**: 70% minimum (UI testing)

### Integration Tests

```bash
# Run integration tests
flutter test integration_test/

# Run on specific device
flutter test integration_test/app_test.dart -d <device_id>
```

### Test Structure

```dart
// Example: test/features/sleep_log/domain/usecases/create_sleep_log_test.dart
void main() {
  group('CreateSleepLog', () {
    late CreateSleepLog useCase;
    late MockSleepLogRepository mockRepository;

    setUp(() {
      mockRepository = MockSleepLogRepository();
      useCase = CreateSleepLog(mockRepository);
    });

    test('should create sleep log successfully', () async {
      // Arrange
      final sleepLog = SleepLog(/* ... */);
      when(mockRepository.createSleepLog(sleepLog))
          .thenAnswer((_) async => Right(sleepLog));

      // Act
      final result = await useCase(sleepLog);

      // Assert
      expect(result, Right(sleepLog));
      verify(mockRepository.createSleepLog(sleepLog));
    });
  });
}
```

---

## 🚢 Deployment

### Supabase Production Setup

```bash
# Link to production project
supabase link --project-ref your-project-ref

# Create production database
supabase db push --project-ref your-project-ref

# Deploy Edge Functions to production
supabase functions deploy calculate-insights --project-ref your-project-ref
supabase functions deploy generate-sleep-score --project-ref your-project-ref

# Set production secrets
supabase secrets set OPENAI_API_KEY=your-key --project-ref your-project-ref
```

### iOS Deployment

```bash
# Build for release
flutter build ios --release

# Open in Xcode for App Store upload
open ios/Runner.xcworkspace

# In Xcode:
# 1. Select "Product" > "Archive"
# 2. Validate and upload to App Store Connect
# 3. Submit for review
```

**Prerequisites:**
- Apple Developer Account ($99/year)
- App Store Connect app created
- Provisioning profiles configured
- App icons and launch screens added

### Android Deployment

```bash
# Build app bundle (recommended format)
flutter build appbundle --release

# Or build APK
flutter build apk --release

# Locate bundle
# build/app/outputs/bundle/release/app-release.aab

# Upload to Google Play Console manually or via fastlane
```

**Prerequisites:**
- Google Play Developer Account ($25 one-time)
- App signing key generated
- Google Play Console app created
- Store listing and screenshots prepared

### CI/CD Pipeline

The project includes a GitHub Actions workflow (`.github/workflows/ci.yml`) that:

1. **On Pull Request:**
   - Runs `flutter analyze`
   - Executes all tests
   - Generates coverage report
   - Checks code formatting

2. **On Main Branch Push:**
   - Builds iOS and Android releases
   - Runs integration tests
   - Uploads artifacts

3. **On Tag Push (vX.Y.Z):**
   - Creates GitHub release
   - Deploys to TestFlight (iOS)
   - Deploys to Internal Testing (Android)

**Manual Deployment:**

```bash
# Tag a release
git tag -a v1.0.0 -m "Release version 1.0.0"
git push origin v1.0.0

# GitHub Actions will automatically build and deploy
```

---

## 🤝 Contributing

We welcome contributions! Please follow these guidelines:

### Getting Started

1. **Fork the repository** on GitHub
2. **Clone your fork** locally
3. **Create a feature branch** from `main`
4. **Make your changes** following our coding standards
5. **Write tests** for your changes (maintain 80%+ coverage)
6. **Run tests and linting** before committing
7. **Submit a pull request** with clear description

### Coding Standards

- **Follow Clean Architecture**: Maintain clear separation between layers
- **Use Riverpod**: All state management through Riverpod providers
- **Write Tests**: Minimum 80% code coverage for new features
- **Document Code**: Use dartdoc comments for public APIs
- **Follow Dart Style**: Use `dart format` and `flutter analyze`
- **Type Safety**: Avoid `dynamic`, use explicit types
- **Error Handling**: Use `Either<Failure, Success>` pattern

### Pull Request Guidelines

- **Title**: Use conventional commit format (e.g., `feat: add audio note recording`)
- **Description**: Explain what and why, reference related issues
- **Tests**: Include unit/widget tests for new functionality
- **Documentation**: Update README or docs if needed
- **Screenshots**: Include before/after screenshots for UI changes
- **Review**: Request review from maintainers

### Code Review Process

1. Automated checks must pass (tests, linting, coverage)
2. At least one maintainer approval required
3. All review comments must be addressed
4. Squash and merge into main branch

### Reporting Bugs

Use GitHub Issues with the bug report template:

- **Title**: Clear, concise description
- **Steps to Reproduce**: Numbered list of steps
- **Expected Behavior**: What should happen
- **Actual Behavior**: What actually happens
- **Environment**: Flutter version, device, OS
- **Screenshots**: If applicable
- **Logs**: Relevant error messages or stack traces

### Feature Requests

Use GitHub Issues with the feature request template:

- **Title**: Feature name
- **Problem**: What problem does this solve?
- **Solution**: Proposed implementation
- **Alternatives**: Other solutions considered
- **Additional Context**: Mockups, research, examples

For architecture questions, see **[TECHNICAL_ARCHITECTURE.md](./TECHNICAL_ARCHITECTURE.md)**.

---

## 📄 License

This project is licensed under the **MIT License**.

```
MIT License

Copyright (c) 2026 Your Organization

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

See [LICENSE](./LICENSE) file for full license text.

---

## 🙏 Acknowledgments

This project was inspired by and built with amazing technologies:

### Inspiration
- **[Rise Sleep Tracker](https://apps.apple.com/us/app/rise-sleep-tracker/id1453884781)** - The original app that inspired this clone
- **Sleep Science Research** - Based on validated sleep research and circadian rhythm science

### Technologies
- **[Flutter](https://flutter.dev/)** - Google's UI toolkit for building natively compiled applications
- **[Dart](https://dart.dev/)** - The programming language optimized for building mobile apps
- **[Supabase](https://supabase.com/)** - Open source Firebase alternative with PostgreSQL
- **[Riverpod](https://riverpod.dev/)** - A reactive caching and data-binding framework
- **[PostgreSQL](https://www.postgresql.org/)** - The world's most advanced open source database

### Libraries & Tools
- **fl_chart** - Beautiful and interactive charts
- **go_router** - Declarative routing for Flutter
- **sqflite** - SQLite plugin for Flutter
- **flutter_secure_storage** - Secure, encrypted storage
- **Deno** - Runtime for Edge Functions

### Community
- **Flutter Community** - For excellent packages and support
- **Supabase Community** - For backend expertise and examples
- **Open Source Contributors** - Everyone who contributed to dependencies

---

## 📞 Support

### Documentation
- **Complete Docs**: See the `/docs` folder for 99,200+ words of documentation
- **Technical Questions**: Check [TECHNICAL_ARCHITECTURE.md](./TECHNICAL_ARCHITECTURE.md)
- **API Questions**: Check [API_DESIGN.md](./API_DESIGN.md)
- **Feature Specs**: Check [FEATURE_SPECIFICATIONS.md](./FEATURE_SPECIFICATIONS.md)

### Getting Help
- **GitHub Issues**: For bug reports and feature requests
- **Discussions**: For questions and community support
- **Email**: support@sleeptracker.com (project maintainers)

### Useful Links
- **Flutter Documentation**: https://docs.flutter.dev/
- **Supabase Documentation**: https://supabase.com/docs
- **Riverpod Documentation**: https://riverpod.dev/docs
- **Dart Language Tour**: https://dart.dev/guides/language/language-tour

---

## 🗺️ Roadmap

This project follows a 6-month development timeline with 2-week sprints. See **[ROADMAP.md](./ROADMAP.md)** for detailed planning.

**Current Phase**: Documentation Complete ✅

**Next Steps**:
1. ⏳ **Phase 1**: Architecture design and database setup
2. ⏳ **Phase 2**: Core sleep logging and debt tracking
3. ⏳ **Phase 3**: Energy predictions and insights
4. ⏳ **Phase 4**: Better sleep tools and audio library
5. ⏳ **Phase 5**: Testing, refinement, and optimization
6. ⏳ **Phase 6**: Beta testing and app store submission

**Milestones**:
- ✅ Complete documentation (99,200+ words)
- ⏳ Working prototype with local data
- ⏳ Backend integration with Supabase
- ⏳ Beta release to TestFlight/Internal Testing
- ⏳ Public release on App Store and Google Play

---

## 📊 Project Status

**Documentation**: ✅ **Complete** (7 files, 99,200+ words)
- Planning, design, and technical specs fully documented
- Ready for implementation

**Implementation**: ⏳ **Not Started**
- Supabase project creation pending
- Flutter project initialization pending
- Follow ROADMAP.md for implementation timeline

**Testing Coverage**: ⏳ **0%** (target: 80%)

**Deployment**: ⏳ **Not Deployed**
- Target: iOS App Store + Google Play Store

---

## 🌟 Quick Links

- **[Get Started](##-quick-start)** - Setup instructions
- **[Documentation](##-documentation)** - All technical docs
- **[Contributing](##-contributing)** - How to contribute
- **[Roadmap](./ROADMAP.md)** - Development timeline
- **[Architecture](./TECHNICAL_ARCHITECTURE.md)** - Technical deep-dive
- **[API Design](./API_DESIGN.md)** - Backend specification

---

<div align="center">

**Built with ❤️ using Flutter and Supabase**

[Report Bug](https://github.com/your-org/sleep-tracker/issues) · [Request Feature](https://github.com/your-org/sleep-tracker/issues) · [Documentation](./docs/)

</div>
