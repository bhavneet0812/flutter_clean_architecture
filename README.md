# Clean Architecture Flutter App

A complete Flutter demo application demonstrating **Clean Architecture** principles with proper separation of concerns.

## Project Structure

The project follows a comprehensive clean architecture pattern with the following layers:

### Layers

1. **Presentation Layer** (`features/`)
   - Pages, Widgets, State Management (BLoC/Cubit)
   - User interface components

2. **Domain Layer** (`domain/`)
   - Entities, Value Objects
   - Repository interfaces
   - Use Cases
   - Business logic validators

3. **Data Layer** (`data/`)
   - Repository implementations
   - Data sources (Remote, Local)
   - Models and Mappers
   - Network configuration

4. **Core Layer** (`app_core/`)
   - Dependency Injection
   - Routing & Navigation
   - Theme & Styling
   - Localization
   - Configuration
   - Constants & Utils
   - Error Handling
   - Extensions
   - Permissions
   - Analytics
   - Security & Accessibility

### Features

- **Auth** - Login, OTP, Forgot Password
- **Dashboard** - Main dashboard
- **Profile** - User profile management
- **Loyalty** - Loyalty program
- **QR** - QR code generation/scanning
- **Settings** - App settings

### App Core Features

- **DI** - GetIt dependency injection
- **Routing** - Named routes with guards
- **Theme** - Light/Dark theme support
- **Localization** - Multi-language support (EN, HI)
- **Error Handling** - Custom exceptions and failures
- **Utils** - Date, String, Number, Validation utilities
- **Extensions** - Context, String, Iterable, Widget extensions
- **Security** - Secure storage, Jailbreak detection
- **Analytics** - Event tracking
- **Permissions** - Permission management
- **Accessibility** - Accessibility labels and helpers

### Integrations

- **Firebase** - Analytics, Crashlytics, Push Notifications
- **Payments** - Razorpay, Cashfree
- **Maps** - Google Maps
- **Platform Channels** - NFC, Device Info, Secure Screen

### Testing Structure

- **Unit Tests** - Domain logic, Data layer, Utils
- **Widget Tests** - Shared widgets, Feature widgets
- **Integration Tests** - User flows
- **Golden Tests** - Widget appearance
- **Mocks** - Fake API server, Mock repositories

### Key Libraries

- `flutter_bloc` - State management
- `get_it` - Dependency injection
- `dio` - HTTP client
- `hive` - Local storage
- `firebase_core` - Firebase integration
- `dartz` - Functional programming (Either type)
- `equatable` - Value equality
- `intl` - Internationalization

## Getting Started

1. **Install dependencies**
   ```bash
   flutter pub get
   ```

2. **Run the app**
   ```bash
   flutter run
   ```

3. **Build APK/IPA**
   ```bash
   flutter build apk
   flutter build ios
   ```

## Architecture Benefits

✅ Maintainability - Clear separation of concerns
✅ Testability - Easy unit testing
✅ Scalability - Add features without affecting others
✅ Reusability - Shared components and logic
✅ Flexibility - Easy to swap implementations
✅ Independence - Framework independent business logic

## File Organization

```
lib/
├── main.dart                 # Entry point
├── bootstrap.dart            # Initialization
├── app.dart                  # App widget
├── app_core/                 # Core functionality
├── shared/                   # Shared components
├── data/                     # Data layer
├── domain/                   # Domain layer
├── features/                 # Feature modules
├── integrations/             # External integrations
└── platform/                 # Platform channels
```

## Best Practices

- Follow SOLID principles
- Use dependency injection
- Implement proper error handling
- Write comprehensive tests
- Use meaningful naming
- Keep functions small and focused
- Avoid global state
- Use immutable objects

## Contributing

This is a demonstration project. Feel free to adapt and extend for your needs.

## License

MIT License - Use freely for learning and development.
