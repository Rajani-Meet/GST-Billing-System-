# 🤖 AGENT DEVELOPMENT RULES
## TATA GST Billing App — Windsurf / AI Agent Ruleset

> These rules are **mandatory**. The agent must follow every rule below at all times.
> Do not skip, abbreviate, or override any rule without explicit user instruction.

---

## ⚙️ RULE 1 — Project Initialization

Before writing any code:
1. Run `flutter create tata_gst_billing --org com.tata.retail --platforms android,ios` if project doesn't exist
2. Update `pubspec.yaml` with ALL packages listed in `PROMPT.md`
3. Run `flutter pub get`
4. Run `dart run build_runner build --delete-conflicting-outputs` for Hive adapters
5. Verify `flutter analyze` returns zero errors before proceeding

---

## ⚙️ RULE 2 — File Creation Order

Always create files in this order to avoid import errors:
1. `core/constants/` files first
2. `data/models/` (Hive models)
3. Run `build_runner` to generate `.g.dart` files
4. `data/repositories/`
5. `providers/`
6. `services/`
7. `presentation/widgets/common/`
8. `presentation/screens/` (bottom-up: simplest screens first)
9. `app_router.dart`
10. `app.dart` and `main.dart` last

---

## ⚙️ RULE 3 — One File Per Task

- Create **one file at a time**
- After creating each file, confirm it compiles before moving on
- Never create partial files with `// TODO` placeholders and move on — complete each file fully

---

## ⚙️ RULE 4 — No Assumptions

- If a requirement is ambiguous, implement the **most conservative/safe** interpretation
- If a screen's design isn't specified, follow the UI rules in `UI_RULES.md`
- Never invent features not listed in `PROMPT.md` unless tagged as `(bonus)`

---

## ⚙️ RULE 5 — State Management Enforcement

```
Widget  →  Provider  →  Repository  →  Hive
```
- Widgets only call Provider methods, never Hive directly
- Providers only call Repository methods, never Hive directly
- Repositories are the only layer that touches Hive boxes
- Business logic (GST calculation, invoice generation) lives in `core/utils/` only

---

## ⚙️ RULE 6 — GST Calculation Integrity

- ALL GST calculations must use `GstCalculator` class from `core/utils/gst_calculator.dart`
- Never inline GST math in widgets, providers, or repositories
- GstCalculator functions must be **pure** (no side effects, no state)
- Write unit tests in `test/gst_calculator_test.dart` before any billing screen

---

## ⚙️ RULE 7 — Data Model Rules

Each Hive model must have:
```dart
@HiveType(typeId: X)  // X must match the TypeId table in PROMPT.md
class ModelName extends HiveObject {
  @HiveField(0)
  late String id;          // UUID v4

  @HiveField(1)
  late DateTime createdAt;

  // ... remaining fields with sequential @HiveField indices
}
```
- Never reuse a `typeId` or `@HiveField` index
- Always extend `HiveObject` for box operations
- Run `build_runner` after every model change

---

## ⚙️ RULE 8 — Error Handling

Every async operation must be wrapped:
```dart
try {
  // operation
} catch (e, stackTrace) {
  debugPrint('ERROR in ClassName.methodName: $e\n$stackTrace');
  // Show user-friendly error via SnackBar or Dialog
  // Never crash silently
}
```
- No bare `catch (e)` without logging
- Repositories return `Result<T>` or throw typed exceptions — never return `null` on failure

---

## ⚙️ RULE 9 — Testing Requirements

Create tests alongside implementation:
- `test/unit/gst_calculator_test.dart` — Test all 4 slabs + edge cases (0 qty, very large price)
- `test/unit/invoice_number_test.dart` — Test format and auto-increment
- `test/unit/amount_in_words_test.dart` — Test common amounts
- `test/widget/billing_screen_test.dart` — Test add to cart, remove, total update
- Run `flutter test` and confirm all pass before marking feature complete

---

## ⚙️ RULE 10 — Code Style

- Use `flutter_lints` rules (already in `dev_dependencies`)
- Max line length: **100 characters**
- All public classes, methods, and fields must have `///` doc comments
- Prefer `final` over `var` wherever possible
- Prefer `const` constructors wherever possible
- No trailing whitespace, no consecutive blank lines
- File names: `snake_case.dart`
- Class names: `PascalCase`
- Variables/methods: `camelCase`
- Constants: `kConstantName` prefix

---

## ⚙️ RULE 11 — Dependency Injection

Register all providers in `main.dart` using `MultiProvider`:
```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await HiveService.init();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SettingsProvider()),
        ChangeNotifierProvider(create: (_) => ProductProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => InvoiceProvider()),
      ],
      child: const App(),
    ),
  );
}
```

---

## ⚙️ RULE 12 — Navigation

- Use `go_router` for ALL navigation
- Named routes only — no `Navigator.push` with `MaterialPageRoute`
- Route constants defined in `core/router/app_router.dart`
- Pass complex objects via `extra` parameter, not query params

---

## ⚙️ RULE 13 — Platform Checks

- Confirm the feature works on both **Android** and **iOS**
- Use `Platform.isAndroid` / `Platform.isIOS` only in platform-specific utility code
- PDF sharing must use `share_plus` (cross-platform)
- File paths must use `path_provider` (never hardcoded paths)

---

## ⚙️ RULE 14 — Performance Rules

- Use `const` widgets everywhere possible
- Use `ListView.builder` (never `ListView` with children list) for lists > 5 items
- Use `RepaintBoundary` around charts
- Avoid rebuilding large trees: use `Selector<T>` instead of `Consumer<T>` for partial rebuilds
- Large PDF generation must happen in an `Isolate` via `compute()`

---

## ⚙️ RULE 15 — Commit Checkpoints

After completing each major feature, produce a summary:
```
✅ FEATURE COMPLETE: [Feature Name]
📁 Files created: [list]
🧪 Tests: [pass/fail count]
🔍 flutter analyze: [0 issues / N issues]
⏭️ Next: [next feature name]
```
