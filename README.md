# Mobile Development Fundamentals
## A 5-Day Introductory Course

> **Course Philosophy**: This course teaches mobile development as a discipline. Flutter is used only as a practical tool to demonstrate concepts. The principles you learn apply to iOS (Swift/SwiftUI), Android (Kotlin/Jetpack Compose), React Native, and any mobile platform.

---

## 📚 Course Overview

Mobile development is fundamentally different from web or desktop development. This course focuses on understanding **why** mobile is unique and **how** to think like a mobile developer.

### What Makes Mobile Different?

| Constraint | Impact | Mobile Strategy |
|------------|--------|-----------------|
| **Small screens** (4-7") | Limited space | Prioritize content, use navigation patterns |
| **Touch input** | No hover, fat fingers | 44pt/48dp minimum touch targets |
| **Battery-powered** | Energy constraints | Optimize background work, reduce wake-ups |
| **Intermittent connectivity** | Network unreliable | Offline-first architecture, sync strategies |
| **Varied hardware** | Different capabilities | Adaptive layouts, graceful degradation |
| **App lifecycle** | Paused/resumed frequently | Save state, handle interruptions |

### Learning Objectives
By the end of this course, you'll understand:
- How mobile operating systems manage apps (processes, memory, lifecycle)
- Mobile-specific UI/UX patterns and why they exist
- Data architecture for offline-first mobile apps
- Network strategies for unreliable connections
- Performance optimization for battery and memory
- Platform-specific build and distribution systems

### Prerequisites
- Basic programming knowledge (variables, functions, conditionals)
- Familiarity with any language (JavaScript, Python, Java, etc.)
- **No mobile or Flutter experience required**

---

## 🔧 Technical Setup

### Install Flutter (Our Demonstration Tool)

**What is Flutter?** A cross-platform framework by Google that compiles to native code for iOS, Android, Web, and Desktop. We use it because:
- Single codebase demonstrates concepts for all platforms
- Fast development with hot reload
- Free and open-source

**Installation**:
1. Visit [flutter.dev/docs/get-started/install](https://flutter.dev/docs/get-started/install)
2. Download Flutter SDK for your OS
3. Add to PATH and run `flutter doctor`

### Run the Demo App
```bash
cd mobile_fundamentals_app
flutter pub get
flutter run
```

Choose a target: Chrome (easiest), Android Emulator, or iOS Simulator (macOS only).

---

## 📖 Glossary of Mobile Development Terms

Before we begin, let's define key terms you'll encounter. **Bookmark this section** - you'll reference it often!

### Platform & Architecture Terms

**Operating System (OS)**: The software managing hardware and apps. Mobile OSes: iOS (Apple), Android (Google).

**Native App**: An app built specifically for one platform using platform-specific languages (Swift for iOS, Kotlin for Android).

**Cross-Platform Framework**: Tools that let you write once, run on multiple platforms (Flutter, React Native, Xamarin).

**Sandbox**: An isolated environment where each app runs. Apps cannot access other apps' data or system files without permission. This is a security feature.

**Process**: A running instance of an app. Mobile OSes aggressively kill background processes to save battery and memory.

**Thread**: A unit of execution within a process. Mobile apps have a **main thread** (UI) and **background threads** (heavy work).

### Build & Compilation Terms

**JIT (Just-In-Time) Compilation**: Code is compiled as it runs. Used in **debug mode** for fast iteration and hot reload.

**AOT (Ahead-Of-Time) Compilation**: Code is compiled before running. Used in **release mode** for optimized performance.

**Debug Build**: A version of your app with debugging tools enabled. Larger, slower, but allows hot reload and DevTools.

**Release Build**: An optimized version for distribution. Smaller, faster, no debugging tools.

**Gradle**: Android's build system. It compiles your code, manages dependencies, and creates APK/AAB files.

**Xcode**: Apple's IDE and build system for iOS/macOS apps. Required for building iOS apps.

**APK (Android Package)**: A single file containing your Android app. Can be installed directly on devices.

**AAB (Android App Bundle)**: Google Play's preferred format. Google generates optimized APKs for each device type.

**IPA (iOS App Archive)**: The file format for distributing iOS apps.

### UI & Framework Terms

**Widget**: A reusable UI component (button, text, image). In Flutter, everything is a widget. In iOS, these are called "Views". In Android, "Views" or "Composables".

**Component**: Similar to widget - a building block of UI. React Native uses "Components", SwiftUI uses "Views".

**State**: Data that can change over time and affects what the UI displays. Examples: user input, loaded data, toggle switches.

**Stateful**: A UI component that can change based on state (e.g., a counter that increments).

**Stateless**: A UI component that never changes once created (e.g., a static label).

**Lifecycle**: The stages an app or screen goes through (created → active → paused → destroyed). Understanding lifecycle is critical for mobile development.

**Hook**: A function that lets you "hook into" framework features. Used in React (Native) and Flutter (via packages). Examples: `useState`, `useEffect`.

**Declarative UI**: You describe *what* the UI should look like, and the framework updates it. Modern approach (Flutter, SwiftUI, Jetpack Compose).

**Imperative UI**: You manually update the UI with commands (`setText()`, `setVisible()`). Old approach (UIKit, Android Views).

### Screen & Layout Terms

**dp (Density-independent Pixel)**: Android's unit for sizing. 1dp = 1 pixel on a 160dpi screen. Ensures consistent sizes across devices.

**pt (Point)**: iOS's unit for sizing. 1pt = 1 pixel on non-Retina, 2 pixels on Retina (@2x), 3 pixels on Retina HD (@3x).

**Viewport**: The visible area of the screen. On mobile, this is the entire screen minus system UI (status bar, navigation bar).

**Safe Area**: The area of the screen not obscured by notches, rounded corners, or system UI. Always layout within the safe area.

**Responsive Design**: UI that adapts to different screen sizes (phone, tablet, landscape).

**Adaptive Design**: UI that changes based on platform (Material Design on Android, Cupertino on iOS).

### Data & Networking Terms

**Persistence**: Saving data so it survives app restarts. Methods: SharedPreferences, files, databases.

**SharedPreferences** (Android) / **UserDefaults** (iOS): Simple key-value storage for settings and small data.

**SQLite**: A lightweight database built into mobile OSes. Used for structured data (contacts, messages).

**Cache**: Temporary storage for faster access. Example: downloaded images, API responses.

**Sync**: Updating local data with server data. Strategies: pull (app requests), push (server sends), bidirectional.

**REST API**: A web service that apps call to get/send data. Uses HTTP methods (GET, POST, PUT, DELETE).

**JSON**: A text format for data exchange. Mobile apps often receive data as JSON from APIs.

**Async/Await**: A pattern for handling operations that take time (network requests, file I/O) without blocking the UI.

### Performance Terms

**FPS (Frames Per Second)**: How many times the screen updates per second. Mobile targets 60 FPS (16ms per frame).

**Jank**: Stuttering or lag in animations. Caused by slow operations on the main thread.

**Memory Leak**: When an app doesn't release unused memory, eventually causing crashes.

**Tree Shaking**: Removing unused code from the final build to reduce app size.

**Obfuscation**: Renaming code to make it harder to reverse-engineer. Used in release builds.

---

## 📅 Day 1: Mobile Platform Architecture

### Learning Objectives
- Understand how mobile OSes differ from desktop OSes
- Learn the mobile app lifecycle
- Grasp memory and process management
- Understand the permission system

### 1.1 How Mobile Operating Systems Work

#### Process Management

**Desktop OS** (Windows, macOS):
- Apps run until you close them
- Multitasking: many apps active simultaneously
- Generous memory (8GB+)

**Mobile OS** (iOS, Android):
- Apps are **aggressively suspended** when moved to background
- Only a few apps truly "run" at once
- Limited memory (2-8GB shared with OS and all apps)

**Why?** Battery life and responsiveness. Mobile OSes prioritize:
1. The app you're currently using
2. System services (phone, messages)
3. Everything else gets suspended or killed

#### The Mobile App Lifecycle

Every mobile app goes through these states:

```
NOT RUNNING → INACTIVE → ACTIVE → BACKGROUND → SUSPENDED → TERMINATED
```

**State Definitions**:

1. **Not Running**: App hasn't been launched
2. **Inactive**: App is transitioning (e.g., phone call incoming)
3. **Active**: App is in the foreground and receiving events
4. **Background**: App is not visible but executing code (limited time: ~30 seconds on iOS, varies on Android)
5. **Suspended**: App is in memory but not executing code
6. **Terminated**: App is removed from memory

**Critical Concept**: Your app can be **killed at any time** when in the background. You must save state before entering background.

**Platform Comparison**:
- **iOS**: Strict lifecycle, apps get ~30 seconds in background
- **Android**: More flexible, but still aggressive with memory
- **Both**: Use background tasks for long operations (downloads, location tracking)

#### Memory Management

Mobile devices have **limited RAM**. The OS monitors memory usage and kills apps when memory is low.

**Memory Hierarchy** (fastest → slowest):
1. **RAM**: Active data (current screen, user input)
2. **Disk Cache**: Recently used data (images, API responses)
3. **Persistent Storage**: Saved data (database, files)
4. **Network**: Fetch from server

**Best Practice**: Keep only essential data in memory. Load on-demand, cache aggressively, persist important data.

#### The Sandbox & Permissions

**Sandbox**: Each app runs in an isolated container. It cannot:
- Access other apps' data
- Read system files
- Use hardware (camera, GPS) without permission

**Why?** Security and privacy. Prevents malicious apps from stealing data.

**Permission System**:
- **iOS**: User grants permission when first requested (one-time prompt)
- **Android**: User grants permission at runtime (can revoke anytime)

**Common Permissions**:
- Camera, Microphone
- Location (precise or approximate)
- Photos, Contacts
- Notifications

**Best Practice**: Request permissions only when needed, explain why you need them.

### 1.2 Touch Input System

**Desktop**: Mouse has hover, right-click, precise cursor
**Mobile**: Touch has no hover, fat fingers, gestures

**Touch Target Size**:
- **iOS**: Minimum 44pt × 44pt (Apple's guideline)
- **Android**: Minimum 48dp × 48dp (Material Design)
- **Why?** Average finger is ~40-48 pixels wide

**Gesture Types**:
- **Tap**: Single touch (like click)
- **Long Press**: Hold for ~500ms (context menu)
- **Swipe**: Drag finger (scroll, navigate)
- **Pinch**: Two fingers (zoom)
- **Pan**: Drag with one finger (move map)

### 1.3 Screen Density & Resolution

**Problem**: Phones have different pixel densities (100 DPI to 500+ DPI).

**Solution**: Use density-independent units.

**Android (dp)**:
- 1dp = 1 pixel on a 160 DPI screen
- On a 320 DPI screen, 1dp = 2 pixels
- Result: A 48dp button looks the same size on all devices

**iOS (pt)**:
- 1pt = 1 pixel on non-Retina
- 1pt = 2 pixels on Retina (@2x)
- 1pt = 3 pixels on Retina HD (@3x)

**Flutter**: Uses logical pixels (similar to dp/pt)

### 1.4 Demo: Lifecycle Observer

**Concept Demonstrated**: App lifecycle states

**Flutter Implementation** (minimal code, focus on concept):

```dart
// This widget observes when the app goes to background/foreground
class LifecycleDemo extends StatefulWidget {
  @override
  State<LifecycleDemo> createState() => _LifecycleDemoState();
}

class _LifecycleDemoState extends State<LifecycleDemo> 
    with WidgetsBindingObserver {
  
  String _currentState = 'Active';

  @override
  void initState() {
    super.initState();
    // Register as an observer
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    // Unregister when widget is destroyed
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // This is called when app state changes
    setState(() {
      switch (state) {
        case AppLifecycleState.resumed:
          _currentState = 'Active (Foreground)';
          break;
        case AppLifecycleState.inactive:
          _currentState = 'Inactive (Transitioning)';
          break;
        case AppLifecycleState.paused:
          _currentState = 'Background';
          // SAVE STATE HERE!
          break;
        case AppLifecycleState.detached:
          _currentState = 'Terminated';
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Lifecycle Demo')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Current App State:', style: TextStyle(fontSize: 18)),
            SizedBox(height: 16),
            Text(_currentState, 
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            SizedBox(height: 32),
            Text('Try: Press home button, then return to app'),
          ],
        ),
      ),
    );
  }
}
```

**Exercise 1.1**: Run the app, press the home button (or switch apps), then return. Observe the state changes.

**Exercise 1.2**: Add a counter that increments each time the app resumes. This demonstrates state that survives backgrounding.

### 1.5 Platform Comparison: Native vs Cross-Platform

| Aspect | Native (Swift/Kotlin) | Cross-Platform (Flutter) |
|--------|----------------------|--------------------------|
| **Performance** | Best (direct OS calls) | Near-native (compiled code) |
| **UI** | Platform-specific | Custom rendering |
| **Code Reuse** | 0% (separate iOS/Android) | ~95% (shared codebase) |
| **Access to Features** | Immediate (new OS features) | Delayed (framework update) |
| **Learning Curve** | 2 languages, 2 SDKs | 1 language, 1 SDK |

**When to use Native**:
- Performance-critical apps (games, video editors)
- Heavy use of platform-specific features
- Large team with iOS/Android specialists

**When to use Cross-Platform**:
- Standard apps (social, productivity, e-commerce)
- Small team or solo developer
- Rapid prototyping

---

## 📅 Day 2: Mobile UI Paradigms & Navigation

### Learning Objectives
- Understand mobile-specific UI patterns
- Learn navigation models (stack, tab, drawer)
- Grasp design systems (Material, Human Interface)
- Build adaptive and responsive layouts

### 2.1 Mobile Design Systems

**Design System**: A set of rules for how UI should look and behave.

#### Material Design (Google/Android)

**Philosophy**: Physical metaphors (paper, shadows, motion)

**Key Principles**:
- **Elevation**: Shadows indicate hierarchy (FAB floats above content)
- **Motion**: Meaningful transitions (shared element transitions)
- **Color**: Bold, vibrant palettes
- **Components**: FAB, Bottom Navigation, Snackbar, Card

**Specifications**:
- Touch targets: 48dp minimum
- Corner radius: 4dp (default)
- Elevation: 0dp (flat) to 24dp (dialog)

#### Human Interface Guidelines (Apple/iOS)

**Philosophy**: Clarity, deference, depth

**Key Principles**:
- **Clarity**: Text is legible, icons are precise
- **Deference**: UI defers to content (minimal chrome)
- **Depth**: Layers and motion create hierarchy
- **Components**: Tab Bar, Navigation Bar, Action Sheet, Card

**Specifications**:
- Touch targets: 44pt minimum
- Corner radius: 8-10pt (default)
- Blur effects: Translucent backgrounds

**Platform Comparison**:

| Element | Material (Android) | HIG (iOS) |
|---------|-------------------|-----------|
| **Primary Action** | FAB (bottom-right) | Button in nav bar |
| **Navigation** | Drawer, Bottom Nav | Tab Bar (bottom) |
| **Alerts** | Snackbar (bottom) | Alert (center) |
| **Back** | System back button | Swipe from left edge |

### 2.2 Navigation Patterns

Mobile apps use different navigation patterns than web apps (no URL bar!).

#### Stack Navigation (Most Common)

**Concept**: Screens are stacked like cards. Push a new screen on top, pop to go back.

```
Home → Detail → Edit
 ↑       ↑       ↑
[Back] [Back] [Back]
```

**Use Cases**:
- List → Detail (emails, products)
- Form flows (signup: email → password → profile)
- Hierarchical content (settings → account → change password)

**Platform Behavior**:
- **Android**: System back button pops the stack
- **iOS**: Swipe from left edge pops the stack

**Implementation** (Flutter example):
```dart
// Push a new screen
Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => DetailScreen()),
);

// Pop back
Navigator.pop(context);

// Pop with result (e.g., user selected an item)
Navigator.pop(context, selectedItem);
```

#### Tab Navigation

**Concept**: Multiple top-level sections, switch between them.

```
[Home] [Search] [Profile]
  ↑       ↓        ↓
Active  Inactive Inactive
```

**Use Cases**:
- Apps with distinct sections (Instagram: Feed, Search, Profile)
- Equal-priority features (Music: Library, Browse, Radio)

**Best Practices**:
- 3-5 tabs (more = overwhelming)
- Icons + labels (clarity)
- Persist state (switching tabs doesn't reload)

**Platform Differences**:
- **Android**: Bottom navigation (Material)
- **iOS**: Tab bar at bottom (HIG)

#### Drawer Navigation

**Concept**: Side menu that slides in from the left.

**Use Cases**:
- Secondary features (settings, help, about)
- Apps with many sections (Gmail: Inbox, Sent, Drafts, etc.)

**Best Practices**:
- Don't hide primary features in drawer
- Use for navigation, not actions
- Android: Hamburger icon (☰) opens drawer

### 2.3 Responsive & Adaptive Design

**Responsive**: UI adapts to different screen sizes
**Adaptive**: UI changes based on platform or context

#### Responsive Design

**Breakpoints** (common):
- **Phone**: < 600dp width
- **Tablet**: 600-840dp width
- **Desktop**: > 840dp width

**Strategies**:
- **Reflow**: Single column on phone, two columns on tablet
- **Scale**: Larger text and touch targets on tablet
- **Show/Hide**: Hide secondary content on small screens

**Example**: Email app
- **Phone**: List view only, tap to see detail
- **Tablet**: List + detail side-by-side

#### Adaptive Design

**Platform-Specific UI**:
- **Android**: Material components (FAB, Snackbar)
- **iOS**: Cupertino components (Tab Bar, Action Sheet)

**Flutter Approach**:
```dart
// Detect platform and show appropriate UI
if (Platform.isIOS) {
  return CupertinoButton(...);
} else {
  return ElevatedButton(...);
}
```

### 2.4 Common Mobile UI Patterns

#### List-to-Detail

**Pattern**: Tap item in list → see full details

**Example**: Contacts app (list of names → contact details)

**Implementation**:
1. Display list (ListView)
2. On tap, navigate to detail screen
3. Pass selected item as parameter

#### Pull-to-Refresh

**Pattern**: Swipe down from top → reload data

**Why Mobile?** No F5 key, natural gesture

**Use Cases**: Social feeds, email, news

#### Swipe Actions

**Pattern**: Swipe left/right on list item → reveal actions

**Examples**:
- Email: Swipe left to delete
- Messages: Swipe right to reply

#### Infinite Scroll

**Pattern**: Load more items as user scrolls to bottom

**Why Mobile?** Small screens show fewer items

**Implementation**: Detect scroll position, fetch next page

### 2.5 Demo: Navigation Patterns Screen

**Concept Demonstrated**: Stack, Tab, and Drawer navigation

The demo app includes a "Navigation Patterns" screen showing:
1. **Stack Example**: List → Detail → Edit flow
2. **Tab Example**: Three tabs with different content
3. **Drawer Example**: Side menu with links

**Exercise 2.1**: Navigate through the demo app. Observe:
- How stack navigation feels (back button/swipe)
- How tabs persist state (switch and return)
- When drawer is appropriate vs tabs

**Exercise 2.2**: Modify the demo to add a fourth tab. Notice how it affects usability.

---

## 📅 Day 3: Mobile Data Architecture

### Learning Objectives
- Understand offline-first architecture
- Learn local storage options
- Grasp state management patterns
- Implement data synchronization strategies

### 3.1 Why Mobile Data is Different

**Web App**:
- Always online (assumed)
- Server is source of truth
- Reload page = fresh data

**Mobile App**:
- Intermittent connectivity (subway, airplane, poor signal)
- Local storage is primary
- Sync with server when possible

**Offline-First Architecture**: App works without internet, syncs when connected.

### 3.2 The Mobile Data Hierarchy

```
┌─────────────────────────────────────┐
│  1. In-Memory State (RAM)           │  ← Fastest, lost on app kill
│     Current screen data, user input │
├─────────────────────────────────────┤
│  2. Disk Cache                      │  ← Fast, temporary
│     Images, API responses           │
├─────────────────────────────────────┤
│  3. Persistent Storage              │  ← Slower, permanent
│     Database, files, preferences    │
├─────────────────────────────────────┤
│  4. Remote Server (Network)         │  ← Slowest, requires internet
│     API, cloud storage              │
└─────────────────────────────────────┘
```

**Strategy**: Load from fastest available source, sync to slower layers.

### 3.3 State Management

**State**: Data that changes over time and affects the UI.

**Types of State**:

1. **Ephemeral State** (UI State):
   - Current tab, scroll position, form input
   - Lives in a single screen
   - Lost when screen is destroyed
   - **Example**: Text in a search box

2. **App State** (Persistent State):
   - User preferences, logged-in status, cart items
   - Shared across screens
   - Survives app restarts (if saved)
   - **Example**: Dark mode setting

**State Management Patterns**:

#### Local State (Simple)
```dart
class _CounterScreenState extends State<CounterScreen> {
  int _count = 0; // This is state

  void _increment() {
    setState(() {
      _count++; // Update state → UI rebuilds
    });
  }
}
```

**When to use**: Single-screen data, simple apps

#### Lifted State (Shared)
Pass state down from parent to children.

**When to use**: Multiple screens need same data

#### Global State (Complex)
Use a state management solution (Provider, Riverpod, Bloc).

**When to use**: Large apps, complex data flows

### 3.4 Local Storage Options

#### SharedPreferences / UserDefaults

**What**: Simple key-value storage
**Use Cases**: Settings, flags, small data
**Size Limit**: ~1MB (practical limit)

**Platform**:
- **Android**: SharedPreferences (XML file)
- **iOS**: UserDefaults (plist file)
- **Flutter**: shared_preferences package

**Example**:
```dart
// Save
final prefs = await SharedPreferences.getInstance();
await prefs.setString('username', 'Alice');
await prefs.setBool('darkMode', true);

// Load
final username = prefs.getString('username') ?? 'Guest';
final darkMode = prefs.getBool('darkMode') ?? false;
```

**Best Practices**:
- Don't store sensitive data (use secure storage)
- Don't store large data (use database)
- Good for: theme, language, onboarding completed

#### File Storage

**What**: Read/write files to disk
**Use Cases**: Large text, JSON, images, documents
**Size Limit**: Device storage

**Platform**:
- **Android**: Internal storage (`/data/data/app/`) or external (`/sdcard/`)
- **iOS**: Documents directory or Cache directory

**Example**:
```dart
// Get app directory
final directory = await getApplicationDocumentsDirectory();
final file = File('${directory.path}/notes.txt');

// Write
await file.writeAsString('My notes here');

// Read
final contents = await file.readAsString();
```

**Best Practices**:
- Use Documents for user data
- Use Cache for temporary data (can be deleted by OS)

#### SQLite Database

**What**: Relational database built into mobile OSes
**Use Cases**: Structured data, queries, relationships
**Size Limit**: Device storage (can handle millions of rows)

**Platform**:
- **Android**: Built-in SQLite
- **iOS**: Built-in SQLite
- **Flutter**: sqflite package

**Example Schema**:
```sql
CREATE TABLE contacts (
  id INTEGER PRIMARY KEY,
  name TEXT,
  email TEXT,
  created_at INTEGER
);
```

**When to use**:
- Multiple tables with relationships
- Need to query/filter data
- Large datasets

**Best Practices**:
- Index frequently queried columns
- Use transactions for bulk inserts
- Close database connections

#### Secure Storage

**What**: Encrypted storage for sensitive data
**Use Cases**: Auth tokens, passwords, API keys

**Platform**:
- **Android**: Keystore system
- **iOS**: Keychain
- **Flutter**: flutter_secure_storage package

**Example**:
```dart
final storage = FlutterSecureStorage();

// Save
await storage.write(key: 'auth_token', value: 'abc123');

// Load
final token = await storage.read(key: 'auth_token');
```

### 3.5 Data Synchronization Strategies

**Problem**: Local data gets out of sync with server.

**Strategies**:

#### 1. Pull (Client Requests)
App fetches latest data from server.

**When**: App launches, user pulls to refresh

**Pros**: Simple, user-controlled
**Cons**: Stale data between pulls

#### 2. Push (Server Sends)
Server notifies app of changes via push notifications.

**When**: Real-time updates needed (chat, notifications)

**Pros**: Instant updates
**Cons**: Requires push notification setup

#### 3. Bidirectional Sync
Local changes upload to server, server changes download to app.

**Challenges**:
- Conflict resolution (user edited offline, server has newer version)
- Timestamp-based or version-based merging

**Example Flow**:
```
1. User edits note offline
2. App saves to local database
3. App detects internet connection
4. App uploads changes to server
5. Server returns latest version
6. App merges and updates local database
```

### 3.6 Demo: Data Persistence Screen

**Concept Demonstrated**: SharedPreferences, file storage, and state management

The demo app includes a "Data Persistence" screen showing:
1. **Counter with SharedPreferences**: Survives app restart
2. **Notes with File Storage**: Save/load text files
3. **Settings with State**: Dark mode toggle

**Exercise 3.1**: Increment the counter, close the app, reopen. The counter persists!

**Exercise 3.2**: Write a note, save it, close the app, reopen. The note is still there.

**Exercise 3.3**: Toggle dark mode. Notice how state updates the entire app theme.

---

## 📅 Day 4: Mobile Networking & Communication

### Learning Objectives
- Understand mobile network constraints
- Learn HTTP request patterns for mobile
- Handle offline scenarios gracefully
- Implement background data fetching
- Understand push notifications

### 4.1 Mobile Network Challenges

**Desktop/Web**:
- Stable connection (Wi-Fi/Ethernet)
- High bandwidth
- Low latency

**Mobile**:
- Intermittent connectivity (tunnels, elevators, rural areas)
- Variable bandwidth (5G → 4G → 3G → Edge)
- Higher latency
- Battery cost (radio is power-hungry)

**Mobile Network Strategy**:
1. **Assume offline**: App should work without internet
2. **Minimize requests**: Batch operations, cache aggressively
3. **Handle failures**: Retry logic, queue requests
4. **Show status**: Loading, error, offline indicators

### 4.2 HTTP Requests in Mobile Apps

**REST API**: Most mobile apps communicate with servers via REST APIs.

**HTTP Methods**:
- **GET**: Retrieve data (e.g., fetch user profile)
- **POST**: Create data (e.g., submit form)
- **PUT/PATCH**: Update data (e.g., edit profile)
- **DELETE**: Remove data (e.g., delete post)

**Request Flow**:
```
App → HTTP Request → Server
App ← HTTP Response ← Server
```

**Response Codes**:
- **200**: Success
- **201**: Created
- **400**: Bad request (client error)
- **401**: Unauthorized (need to log in)
- **404**: Not found
- **500**: Server error

**Example** (Flutter):
```dart
import 'package:http/http.dart' as http;
import 'dart:convert';

Future<User> fetchUser(int id) async {
  final response = await http.get(
    Uri.parse('https://api.example.com/users/$id'),
  );

  if (response.statusCode == 200) {
    // Success: parse JSON
    return User.fromJson(jsonDecode(response.body));
  } else {
    // Error: throw exception
    throw Exception('Failed to load user');
  }
}
```

### 4.3 Handling Network States

**Network States**:
1. **Loading**: Request in progress
2. **Success**: Data received
3. **Error**: Request failed
4. **Offline**: No internet connection

**UI Patterns**:

#### Loading State
Show spinner or skeleton screen.

```dart
if (isLoading) {
  return CircularProgressIndicator();
}
```

#### Success State
Display data.

```dart
if (data != null) {
  return ListView(children: data.map((item) => ListTile(...)));
}
```

#### Error State
Show error message with retry button.

```dart
if (error != null) {
  return Column(
    children: [
      Text('Error: $error'),
      ElevatedButton(
        onPressed: retry,
        child: Text('Retry'),
      ),
    ],
  );
}
```

#### Offline State
Show cached data with offline indicator.

```dart
if (isOffline) {
  return Column(
    children: [
      Banner(message: 'Offline - showing cached data'),
      ListView(children: cachedData.map(...)),
    ],
  );
}
```

### 4.4 Caching Strategies

**Why Cache?** Reduce network requests, improve performance, enable offline use.

**Cache Levels**:

#### 1. Memory Cache (RAM)
**Lifetime**: Until app is killed
**Use**: Current session data

```dart
Map<String, User> _userCache = {};

Future<User> getUser(String id) async {
  if (_userCache.containsKey(id)) {
    return _userCache[id]!; // Return cached
  }
  
  final user = await fetchUser(id);
  _userCache[id] = user; // Cache it
  return user;
}
```

#### 2. Disk Cache
**Lifetime**: Until manually deleted or expired
**Use**: Images, API responses

**Example**: Image caching
```dart
// First load: fetch from network, save to disk
// Next load: load from disk (instant)
```

#### 3. HTTP Cache Headers
Server tells app how long to cache responses.

```
Cache-Control: max-age=3600  // Cache for 1 hour
```

**Best Practices**:
- Cache images aggressively (they don't change often)
- Cache API responses with expiration (e.g., 5 minutes)
- Invalidate cache on user action (e.g., pull-to-refresh)

### 4.5 Background Data Fetching

**Problem**: User opens app → sees stale data → waits for refresh.

**Solution**: Fetch data in background before user opens app.

**Approaches**:

#### 1. Background Fetch (iOS/Android)
OS wakes app periodically to fetch data.

**iOS**: Background App Refresh (system decides when)
**Android**: WorkManager (scheduled tasks)

**Use Cases**: News apps, social feeds, email

#### 2. Push Notifications with Data
Server sends push notification with data payload.

**Use Cases**: New message, friend request, breaking news

### 4.6 Push Notifications

**What**: Messages sent from server to device, even when app is closed.

**Architecture**:
```
Your Server → FCM/APNs → User's Device → Your App
```

**FCM**: Firebase Cloud Messaging (Android & iOS)
**APNs**: Apple Push Notification service (iOS only)

**Types**:

1. **Notification-only**: Shows alert, user taps to open app
2. **Data-only**: Silent, app processes in background
3. **Combined**: Alert + data payload

**Example Payload**:
```json
{
  "notification": {
    "title": "New Message",
    "body": "Alice sent you a message"
  },
  "data": {
    "message_id": "12345",
    "sender": "alice"
  }
}
```

**Best Practices**:
- Request permission (don't spam)
- Personalize notifications
- Allow users to opt-out
- Don't overuse (battery drain, annoyance)

### 4.7 Demo: Network States Screen

**Concept Demonstrated**: HTTP requests, loading/error/success states, offline handling

The demo app includes a "Network States" screen showing:
1. **Quote API**: Fetch random quote, show loading → success/error
2. **Offline Indicator**: Banner when no internet
3. **Retry Button**: Manual retry on error
4. **Cached Data**: Show last successful response when offline

**Exercise 4.1**: Turn off Wi-Fi, open the screen. See offline indicator and cached data.

**Exercise 4.2**: Turn on Wi-Fi, tap retry. See loading → success transition.

**Exercise 4.3**: Modify the API URL to an invalid endpoint. See error handling.

---

## 📅 Day 5: Performance, Build Systems & Distribution

### Learning Objectives
- Understand mobile performance constraints
- Learn optimization techniques
- Grasp build systems (Gradle, Xcode)
- Understand app signing and distribution
- Learn store submission processes

### 5.1 Mobile Performance Fundamentals

**Goal**: 60 FPS (16ms per frame)

**Why?** Smooth animations and responsive UI. Anything less feels laggy.

**Performance Constraints**:
- **CPU**: Less powerful than desktop
- **GPU**: Optimized for mobile, but limited
- **Battery**: Every operation drains battery
- **Memory**: 2-8GB shared with OS and all apps

### 5.2 Common Performance Issues

#### 1. Slow UI Thread (Jank)

**Problem**: Heavy work on main thread blocks UI rendering.

**Symptoms**: Stuttering animations, unresponsive buttons

**Solution**: Move heavy work to background thread.

**Example**:
```dart
// BAD: Heavy computation on UI thread
List<int> result = computeFactorials(1000000); // Blocks UI!

// GOOD: Use background thread
Future<List<int>> result = compute(computeFactorials, 1000000);
```

**Platform**:
- **iOS**: Use `DispatchQueue.global()` (Swift)
- **Android**: Use `Executors` or Coroutines (Kotlin)
- **Flutter**: Use `compute()` function (spawns isolate)

#### 2. Large Images

**Problem**: Loading 4K images on a 400px ImageView wastes memory.

**Solution**: Resize images to display size.

**Best Practices**:
- Use appropriate image formats (WebP for photos, SVG for icons)
- Compress images (80-90% quality is often indistinguishable)
- Load thumbnails for lists, full-size on detail screen

#### 3. Memory Leaks

**Problem**: Objects not released, memory usage grows, app crashes.

**Common Causes**:
- Listeners not removed
- Timers not cancelled
- Strong reference cycles

**Solution**: Clean up in lifecycle methods.

```dart
@override
void dispose() {
  _controller.dispose(); // Release resources
  _timer.cancel(); // Stop timer
  super.dispose();
}
```

#### 4. Excessive Rebuilds

**Problem**: UI rebuilds too often, wasting CPU.

**Solution**: Use `const` widgets (immutable, reused).

```dart
// BAD: New widget created every rebuild
Text('Hello')

// GOOD: Const widget, reused
const Text('Hello')
```

### 5.3 Performance Profiling

**Tools**:

#### Flutter DevTools
- **Performance View**: See frame rendering times
- **Memory View**: Track memory usage
- **Network View**: Monitor API calls

**How to use**:
```bash
flutter run --profile
# Open DevTools: http://127.0.0.1:9100
```

#### Android Profiler (Android Studio)
- CPU, Memory, Network, Energy profiling

#### Xcode Instruments (iOS)
- Time Profiler, Allocations, Leaks

**What to look for**:
- Frames taking > 16ms (red bars)
- Memory spikes or leaks
- Excessive network requests

### 5.4 Build Systems

**Build System**: Tools that compile your code into an installable app.

#### Gradle (Android)

**What**: Android's build system, written in Groovy/Kotlin.

**Key Files**:
- `build.gradle` (project-level): Global settings
- `build.gradle` (app-level): App configuration
- `gradle.properties`: Build properties

**Common Tasks**:
```bash
./gradlew assembleDebug    # Build debug APK
./gradlew assembleRelease  # Build release APK
./gradlew bundleRelease    # Build release AAB
```

**Configuration**:
```gradle
android {
    compileSdkVersion 33
    defaultConfig {
        applicationId "com.example.app"
        minSdkVersion 21  // Minimum Android version
        targetSdkVersion 33  // Target Android version
        versionCode 1
        versionName "1.0.0"
    }
}
```

**Terms**:
- **compileSdkVersion**: Android SDK version used to compile
- **minSdkVersion**: Oldest Android version supported
- **targetSdkVersion**: Android version you've tested on
- **versionCode**: Integer version (increments with each release)
- **versionName**: Human-readable version (e.g., "1.2.3")

#### Xcode (iOS)

**What**: Apple's IDE and build system for iOS/macOS.

**Key Concepts**:
- **Workspace**: Container for projects
- **Project**: Your app's code and resources
- **Target**: A buildable product (app, extension, test)
- **Scheme**: Defines build configuration (debug/release)

**Build Configurations**:
- **Debug**: For development, includes debugging symbols
- **Release**: For distribution, optimized and stripped

**Common Tasks**:
```bash
xcodebuild -workspace App.xcworkspace -scheme App -configuration Release
```

### 5.5 Debug vs Release Builds

| Aspect | Debug Build | Release Build |
|--------|-------------|---------------|
| **Compilation** | JIT (Just-In-Time) | AOT (Ahead-Of-Time) |
| **Optimization** | None (fast compile) | Full (slow compile) |
| **Size** | Large (~40-60 MB) | Smaller (~15-25 MB) |
| **Performance** | Slow | Fast |
| **Hot Reload** | ✅ Yes | ❌ No |
| **DevTools** | ✅ Enabled | ❌ Disabled |
| **Debugging** | ✅ Symbols included | ❌ Stripped |

**JIT vs AOT**:

**JIT (Just-In-Time)**:
- Code compiled as it runs
- Slower execution, but allows hot reload
- Used in debug mode

**AOT (Ahead-Of-Time)**:
- Code compiled before running
- Faster execution, smaller binary
- Used in release mode

**Flutter Commands**:
```bash
flutter run                  # Debug build (JIT)
flutter run --profile        # Profile build (AOT, with DevTools)
flutter run --release        # Release build (AOT, optimized)
```

### 5.6 App Packaging

#### Android Packaging

**APK (Android Package)**:
- Single file containing app code, resources, and assets
- Can be installed directly on devices (sideloading)
- Larger size (includes code for all CPU architectures)

**AAB (Android App Bundle)**:
- Google Play's preferred format
- Google Play generates optimized APKs for each device
- Smaller downloads (only includes code for user's device)

**Build Commands** (Flutter):
```bash
flutter build apk --release              # Build APK
flutter build appbundle --release        # Build AAB
flutter build apk --split-per-abi        # Build separate APKs per architecture
```

**Output**:
- APK: `build/app/outputs/flutter-apk/app-release.apk`
- AAB: `build/app/outputs/bundle/release/app-release.aab`

#### iOS Packaging

**.app**:
- iOS app bundle (directory with app code and resources)
- Used for simulator testing

**IPA (iOS App Archive)**:
- Compressed .app with signature
- Used for distribution (TestFlight, App Store)

**Build Commands** (Flutter):
```bash
flutter build ios --release
# Then archive in Xcode
```

### 5.7 App Signing

**Why?** Ensures app authenticity and prevents tampering.

#### Android Signing

**Keystore**: A file containing your private key.

**Generate Keystore**:
```bash
keytool -genkey -v -keystore my-release-key.jks \
  -keyalg RSA -keysize 2048 -validity 10000 \
  -alias my-key-alias
```

**⚠️ CRITICAL**: Keep your keystore safe! If you lose it, you can't update your app.

**Configure Signing** (`android/key.properties`):
```
storePassword=<password>
keyPassword=<password>
keyAlias=my-key-alias
storeFile=my-release-key.jks
```

#### iOS Signing

**Requirements**:
- Apple Developer Account ($99/year)
- Signing Certificate (created in Xcode)
- Provisioning Profile (links app to your account)

**Types**:
- **Development**: For testing on your devices
- **Ad Hoc**: For testing on up to 100 devices
- **App Store**: For App Store distribution

**Xcode handles most of this automatically** (Automatic Signing).

### 5.8 Optimization Techniques

#### 1. Tree Shaking

**What**: Removing unused code from the final build.

**How**: Compiler analyzes code, removes unreferenced functions/classes.

**Result**: Smaller app size.

**Flutter**: Enabled by default in release builds.

#### 2. Obfuscation

**What**: Renaming code to make it harder to reverse-engineer.

**Example**:
```dart
// Before obfuscation
class UserProfile { ... }

// After obfuscation
class a { ... }
```

**Flutter Command**:
```bash
flutter build apk --obfuscate --split-debug-info=build/debug-info
```

**⚠️ Note**: Save `debug-info` folder for crash reports (to de-obfuscate stack traces).

#### 3. Asset Compression

**Images**:
- Use WebP format (smaller than PNG/JPEG)
- Provide multiple resolutions (1x, 2x, 3x)
- Compress with tools (TinyPNG, ImageOptim)

**Fonts**:
- Subset fonts (include only used characters)
- Use variable fonts (one file for multiple weights)

#### 4. Code Splitting (Advanced)

**What**: Load features on-demand instead of bundling everything.

**Use Case**: Large apps with rarely-used features.

**Flutter**: Deferred loading (experimental).

### 5.9 Analyzing App Size

**Flutter Command**:
```bash
flutter build apk --analyze-size --target-platform android-arm64
```

**Output**:
```
app-release.apk (total compressed)                               15 MB
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  assets/                                                         2 MB
  lib/arm64-v8a/libflutter.so                                     8 MB
  lib/arm64-v8a/libapp.so                                         3 MB
  classes.dex                                                     1 MB
  resources.arsc                                                  1 MB
```

**Optimization Tips**:
- Large assets? Compress or load from network
- Large libapp.so? Remove unused dependencies
- Large classes.dex? Obfuscate and tree-shake

### 5.10 Store Distribution

#### Google Play Store (Android)

**Requirements**:
- Google Play Developer account ($25 one-time)
- Signed AAB file
- App icon, screenshots, description

**Steps**:
1. Create app in Play Console
2. Upload AAB
3. Fill in store listing (title, description, screenshots)
4. Set pricing (free or paid)
5. Submit for review (1-3 days)

**Release Tracks**:
- **Internal Testing**: Up to 100 testers
- **Closed Testing**: Invite-only beta
- **Open Testing**: Public beta
- **Production**: Public release

#### Apple App Store (iOS)

**Requirements**:
- Apple Developer Program ($99/year)
- Signed IPA file
- App icon, screenshots, description

**Steps**:
1. Create app in App Store Connect
2. Archive in Xcode, upload via Xcode or Transporter
3. Fill in app information
4. Submit for review (1-3 days, stricter than Google)

**TestFlight**: Apple's beta testing platform (up to 10,000 testers).

### 5.11 Demo: Performance Metrics Screen

**Concept Demonstrated**: FPS monitoring, memory usage, build size analysis

The demo app includes a "Performance Metrics" screen showing:
1. **FPS Counter**: Real-time frame rate
2. **Memory Usage**: Current app memory
3. **Build Info**: Debug vs Release, version

**Exercise 5.1**: Run in debug mode, observe FPS. Run in release mode, compare.

**Exercise 5.2**: Build a release APK, check file size:
```bash
flutter build apk --release
ls -lh build/app/outputs/flutter-apk/app-release.apk
```

**Exercise 5.3**: Build with obfuscation, compare size:
```bash
flutter build apk --release --obfuscate --split-debug-info=build/debug-info
```

---

## 🎯 Final Project: Enhance the Demo App

Apply everything you've learned by adding these features:

### Required Features

1. **Offline Indicator** (Day 4):
   - Show banner when device is offline
   - Cache API responses
   - Queue failed requests for retry

2. **Performance Dashboard** (Day 5):
   - Display current FPS
   - Show memory usage
   - Log network requests

3. **Platform-Adaptive UI** (Day 2):
   - Use Material Design on Android
   - Use Cupertino Design on iOS
   - Detect platform and switch components

### Bonus Challenges

4. **Background Sync** (Day 4):
   - Implement background data fetching
   - Show notification when new data arrives

5. **Build Variants** (Day 5):
   - Create separate dev/staging/production builds
   - Use different API endpoints per variant

6. **Accessibility** (Day 2):
   - Add semantic labels for screen readers
   - Ensure minimum touch target sizes
   - Test with TalkBack (Android) / VoiceOver (iOS)

---

## 📚 Further Learning

### Recommended Books
- *Mobile Design Pattern Gallery* by Theresa Neil
- *Designing Mobile Interfaces* by Steven Hoober
- *High Performance Android Apps* by Doug Sillars

### Online Resources
- [Apple Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/)
- [Material Design Guidelines](https://material.io/design)
- [Android Developers Guide](https://developer.android.com/guide)
- [iOS Developer Documentation](https://developer.apple.com/documentation/)

### Next Steps
1. **Build a real app**: Apply concepts to your own idea
2. **Learn native development**: Try Swift (iOS) or Kotlin (Android)
3. **Study advanced topics**: Push notifications, deep linking, app extensions
4. **Publish an app**: Get it on the App Store or Google Play

---

## 🙏 Acknowledgments

This course focuses on mobile development fundamentals. Flutter is used as a demonstration tool, but the concepts apply to all mobile platforms.

**Remember**: You're learning to be a mobile developer, not just a Flutter developer. These principles will serve you whether you build with Flutter, React Native, Swift, or Kotlin.

---

**Happy Mobile Development! 📱**
