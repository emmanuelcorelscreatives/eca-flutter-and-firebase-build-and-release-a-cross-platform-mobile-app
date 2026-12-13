# Flutter and Firebase: Build and Release a Cross-Platform Mobile App

Emmanuel Corels Academy

Take a service-appointment app from a Flutter starter project to a tested, reviewable release candidate. You’ll build the same project throughout eight practical stages, checking each milestone against an observable result and learning how to diagnose failures along the way. The 16 hours of video include guided builds and reviews; independent practice is additional. You’ll need basic programming and asynchronous API concepts, Flutter and Android tooling, and access to a Firebase training project and emulators. iOS builds require suitable macOS, Xcode, and signing access. Where a hosted or paid feature is unavailable, a clearly labeled simulation can support practice; it will not be presented as live deployment evidence. Store publication is optional: the goal is a tested app and an honest release-readiness package.

## Using these materials

Work through the modules in order. Each lesson page identifies its objective and supplied resources. Read setup instructions in each resource before running commands; examples can be lesson-specific rather than parts of one runnable application. Use an isolated practice environment and synthetic data, not production credentials or systems. Cloud and hosted-service exercises may incur charges; review prerequisites and cleanup instructions first.

Expected results in exercises are expectations, not a claim that a test was executed on your machine. Retain your observations and compare them with the stated checks.

## Repaired offline practice track

Start with [the coherent local Flutter app](practice/appointments/README.md):
copyable source, pubspec, unit/widget tests, conflict exercise and honest memory-only
account/notification simulation. It needs no Firebase account. Public SDK/package
downloads are first-time setup only; cached tests can run offline.

[Stage 4 emulator rules and tests](practice/firebase-stage4/README.md) match Lesson
24's root appointments schema and single JPEG path. These require local emulators
and are separate from the Flutter simulation. Never infer server authorization from
a passing in-memory test. The original lesson resources are preserved except for
the documented owner-field and Stage 4 test corrections; no release or live-cloud
operation is authorized by this practice route.

## Curriculum

### 1. Opening orientation

- [1. Course Introduction and Landing-Page Video](modules/01/lessons/01-course-introduction-and-landing-page-video/README.md)

### 2. Stage 1: Dart and Flutter foundations

- [2. Dart types and null safety](modules/02/lessons/02-dart-types-and-null-safety/README.md)
- [3. Widgets and composition](modules/02/lessons/03-widgets-and-composition/README.md)
- [4. Async programming](modules/02/lessons/04-async-programming/README.md)
- [5. Toolchain](modules/02/lessons/05-toolchain/README.md)
- [6. Guided build: Dart and Flutter foundations](modules/02/lessons/06-guided-build-dart-and-flutter-foundations/README.md)
- [7. Challenge and review: Dart and Flutter foundations](modules/02/lessons/07-challenge-and-review-dart-and-flutter-foundations/README.md)

### 3. Stage 2: Responsive navigation and state

- [8. Navigation](modules/03/lessons/08-navigation/README.md)
- [9. Layout](modules/03/lessons/09-layout/README.md)
- [10. State management](modules/03/lessons/10-state-management/README.md)
- [11. Accessibility](modules/03/lessons/11-accessibility/README.md)
- [12. Guided build: Responsive navigation and state](modules/03/lessons/12-guided-build-responsive-navigation-and-state/README.md)
- [13. Challenge and review: Responsive navigation and state](modules/03/lessons/13-challenge-and-review-responsive-navigation-and-state/README.md)

### 4. Stage 3: Firebase identity and access

- [14. Authentication](modules/04/lessons/14-authentication/README.md)
- [15. User state](modules/04/lessons/15-user-state/README.md)
- [16. Security rules](modules/04/lessons/16-security-rules/README.md)
- [17. Emulator tests](modules/04/lessons/17-emulator-tests/README.md)
- [18. Guided build: Firebase identity and access](modules/04/lessons/18-guided-build-firebase-identity-and-access/README.md)
- [19. Challenge and review: Firebase identity and access](modules/04/lessons/19-challenge-and-review-firebase-identity-and-access/README.md)

### 5. Stage 4: Cloud data and validation

- [20. Data model](modules/05/lessons/20-data-model/README.md)
- [21. CRUD operations](modules/05/lessons/21-crud-operations/README.md)
- [22. Transactions](modules/05/lessons/22-transactions/README.md)
- [23. Storage](modules/05/lessons/23-storage/README.md)
- [24. Guided build: Cloud data and validation](modules/05/lessons/24-guided-build-cloud-data-and-validation/README.md)
- [25. Challenge and review: Cloud data and validation](modules/05/lessons/25-challenge-and-review-cloud-data-and-validation/README.md)

### 6. Stage 5: Offline behavior and synchronization

- [26. Local cache](modules/06/lessons/26-local-cache/README.md)
- [27. Pending writes](modules/06/lessons/27-pending-writes/README.md)
- [28. Conflict handling](modules/06/lessons/28-conflict-handling/README.md)
- [29. Recovery](modules/06/lessons/29-recovery/README.md)
- [30. Guided build: Offline behavior and synchronization](modules/06/lessons/30-guided-build-offline-behavior-and-synchronization/README.md)
- [31. Challenge and review: Offline behavior and synchronization](modules/06/lessons/31-challenge-and-review-offline-behavior-and-synchronization/README.md)

### 7. Stage 6: Notifications and privacy

- [32. Permission requests](modules/07/lessons/32-permission-requests/README.md)
- [33. Push handling](modules/07/lessons/33-push-handling/README.md)
- [34. Preference controls](modules/07/lessons/34-preference-controls/README.md)
- [35. Data minimization](modules/07/lessons/35-data-minimization/README.md)
- [36. Guided build: Notifications and privacy](modules/07/lessons/36-guided-build-notifications-and-privacy/README.md)
- [37. Challenge and review: Notifications and privacy](modules/07/lessons/37-challenge-and-review-notifications-and-privacy/README.md)

### 8. Stage 7: Testing and release builds

- [38. Unit and widget tests](modules/08/lessons/38-unit-and-widget-tests/README.md)
- [39. Integration tests](modules/08/lessons/39-integration-tests/README.md)
- [40. Crash diagnostics](modules/08/lessons/40-crash-diagnostics/README.md)
- [41. Signing and release preparation](modules/08/lessons/41-signing-and-release-preparation/README.md)
- [42. Guided build: Testing and release builds](modules/08/lessons/42-guided-build-testing-and-release-builds/README.md)
- [43. Challenge and review: Testing and release builds](modules/08/lessons/43-challenge-and-review-testing-and-release-builds/README.md)

### 9. Stage 8: Capstone rollout package

- [44. Acceptance review](modules/09/lessons/44-acceptance-review/README.md)
- [45. Privacy and support](modules/09/lessons/45-privacy-and-support/README.md)
- [46. Staged rollout](modules/09/lessons/46-staged-rollout/README.md)
- [47. Recovery](modules/09/lessons/47-recovery/README.md)
- [48. Guided build: Capstone rollout package](modules/09/lessons/48-guided-build-capstone-rollout-package/README.md)
- [49. Challenge and review: Capstone rollout package](modules/09/lessons/49-challenge-and-review-capstone-rollout-package/README.md)
