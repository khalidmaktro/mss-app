# Maktro Shop Security (`mss_app`)

Flutter app (Android + iOS) built from the Figma file **Maktro Shop Security (DEV)** (node `4306-6390`), which supersedes the earlier *LORD RAIN – APP* design.
It uses MVVM with a feature-first layout: Provider, get_it, go_router, Hive CE, Dio, Socket.IO and gen-l10n (English, বাংলা, 中文).

## Quick start

```bash
cp .env.example .env          # .env is git-ignored but is a required asset
flutter pub get
dart run build_runner build   # Hive adapters
flutter run
```

### Signing in (before the API is integrated)

**Any valid phone number (or email) with any password signs in.** An unknown login gets a new, empty account on the spot. This is controlled by `MockBackend.acceptAnyLogin` in `lib/core/data/mock/mock_backend.dart`; remove it together with the mock when the real auth API is wired up.

### Demo accounts

There is no backend yet. A local mock backend (stored in Hive) seeds two accounts on first launch.

| Phone / email | Password | State |
|---|---|---|
| `01712345678` / `rain@example.com` | `123456` | Both shops due in 7 days → **Home – Payment**; Rain Electronics has a "Night guard" schedule |
| `01812345678` / `rain.locked@example.com` | `123456` | Rain Mobile Point overdue → that shop is **paused** (Home – Locked, Shop Details – Locked) |

Each shop has its own monthly due. A shop whose due is overdue is paused on its own. Pay it from its card or its Shop Details page and it turns back on immediately. **Billing → Pay now** pays every open due.

You can also create a new account. It starts with no shops, and each device you add opens its first ৳300 due.

## Screens (Figma → code)

| Figma frame | Node | Code |
|---|---|---|
| Onboarding 1–3 | 366:4130 / 4158 / 4185 | `features/onboarding/view/onboarding_screen.dart` |
| Sign In | 366:3985 | `features/auth/view/sign_in_screen.dart` |
| Create Account | 366:4050 | `features/auth/view/create_account_screen.dart` |
| Home / Home – Payment / Home – Locked | 366:2625 / 2476 / 3028 | `features/home/view/home_screen.dart` (`HomeMode`) |
| Shop Details / – Locked | 366:2768 / 3163 | `features/shop/view/shop_details_screen.dart` |
| Add Device | 366:3918 | `features/shop/view/add_device_screen.dart` (+ IMEI barcode scanner) |
| Activity | 366:2892 | `features/activity/view/activity_screen.dart` |
| Profile | 366:3205 | `features/profile/view/profile_screen.dart` |
| My Shops & Devices | 366:3377 | `features/profile/view/my_shops_screen.dart` |
| Language | 366:3483 | `features/profile/view/language_screen.dart` |
| About Maktro | 366:3854 | `features/profile/view/about_screen.dart` |
| Billing | 366:3736 | `features/billing/view/billing_screen.dart` (+ bKash/Nagad/Cash sheet) |
| Help & Support | 366:3531 | `features/support/view/help_screen.dart` |
| New Ticket | 366:3626 | `features/support/view/new_ticket_screen.dart` (+ file picker) |
| Ticket Details | 366:3679 | `features/support/view/ticket_details_screen.dart` |
| Sign In (Phone/Email, EN/বাংলা) | 4306:8000 / 8242 | `features/auth/view/sign_in_screen.dart` |
| Shop settings | 4306:9615 | `features/shop/view/shop_settings_screen.dart` |
| Schedule – Overview / Paused / Empty | 4306:8323 / 9225 / 9346 | `features/schedule/view/schedule_overview_screen.dart` |
| Schedule – How it works | 4306:8471 | `features/schedule/view/schedule_how_screen.dart` |
| Schedule – Create (+ time sheet, warning) | 4306:8569 / 8662 / 9420 / 8825 | `features/schedule/view/schedule_editor_screen.dart`, `time_picker_sheet.dart` |
| Schedule – Saved | 4306:8945 | `features/schedule/view/schedule_saved_screen.dart` |

**Alarm schedules:**
- Each shop has schedules with an ON time, an OFF time and repeat days, plus a **Use schedule** switch.
- `MockBackend.applySchedules()` runs every minute and switches the alarm automatically.
- If you switch the alarm by hand, that choice holds until the next scheduled ON/OFF time.
- Bilingual helper lines (Bangla under English, as in the design) come from `BanglaHint`. They're hidden when the app is already in Bangla.

Not in the design, added so the app works end to end (including an **Add schedule** button and schedule edit/delete):
- Payment-method sheet.
- Edit-shop sheet.
- IMEI scanner.
- Validation messages.
- Empty and error states.
- Terms, Privacy and Forgot-password sheets.
- 中文 on the Language screen.

### Design tokens

- `core/theme/` holds the Figma colours, Outfit/Urbanist type scale, shadows (Figma radius = Flutter `blurRadius`) and asset paths.
- Every icon is the original SVG exported from Figma (`assets/icons/`), rendered at its intrinsic size inside its Figma frame by `AppSvg`.
- `AppBackground` reproduces the blurred pink ellipses.
- `CssGradientBox` reproduces the CSS-angle gradients exactly.
- Noto Sans Bengali is bundled as a fallback font for **৳** and Bangla text.

## Architecture

```
View (screen widgets) ─ watches ─▶ ViewModel (BaseViewModel / LiveViewModel)
                                        │ only talks to
                                        ▼
                         Repository (abstract + Impl, returns ApiResult<T>)
                                        │
                                        ▼
                MockBackend (Hive)  ──▶  later: Dio remote data sources
```

- **Views** contain UI only. `BaseView<T>` provides the ViewModel through `ChangeNotifierProvider`.
- **`LiveViewModel`** reloads silently when the data changes anywhere, so Home, Profile, Activity and Billing stay in sync after a payment, toggle or new device.
- **Repositories** (`core/data/repositories/`) are the only layer that knows where data comes from.
- **Routing** (`core/routing/`): go_router redirects onboarding (first run) → sign in → tabs. The tabs are a `StatefulShellRoute` with the design's bottom nav.

### Moving to the real API

Keep each repository's interface and replace `MockBackend` calls in the `*RepositoryImpl` with `DioClient` calls. `DioClient` already returns `ApiResult<T>` and maps errors to localized `ApiException`s. No ViewModel or screen changes are needed. Then remove the `MockBackend` registration and the `seedIfNeeded()` call in `main.dart`.

## Folders

| Path | What lives there |
|---|---|
| `lib/core/theme/` | Colours, text styles, shadows, asset paths, `ThemeData` |
| `lib/core/widgets/` | Shared design components: background, `AppSvg`, toggle, buttons, inputs, cards, headers, bottom nav, sheets |
| `lib/core/data/` | Models (Hive types), repositories, mock backend |
| `lib/core/routing/` | Route paths and router |
| `lib/core/network/`, `core/socket/` | Dio client and interceptors, `ApiResult`, `ApiException`, Socket.IO service |
| `lib/core/storage/` | Hive init, boxes, `@GenerateAdapters`, `LocalStorage` |
| `lib/core/localization/` | `LocaleProvider`, ARB files (`en`, `bn`, `zh`) and generated localizations |
| `lib/features/<feature>/` | `view_model/` and `view/` per feature |
| `test/golden/` | Renders of every screen at 428×926 |

## Adding a feature (MVVM)

1. **Model**: add it to `core/data/models/`. If it's stored, add `AdapterSpec<T>()` at the end of the list in `core/storage/hive_adapters.dart`, then run `dart run build_runner build` and commit `hive_adapters.g.yaml`.
2. **Repository**: create `abstract interface class XRepository` and `XRepositoryImpl` in `core/data/repositories/`, returning `Future<ApiResult<T>>`.
3. **ViewModel**: in `features/x/view_model/`, extend `BaseViewModel`, or `LiveViewModel` if it should refresh on data changes.
4. **DI**: register it in `core/di/locator.dart`. Repositories use `registerLazySingleton`; ViewModels use `registerFactory` (`registerFactoryParam` for ids).
5. **View**: in `features/x/view/`, use `AppPage` + `PageBody` + `BaseView<XViewModel>`, and build from `core/widgets/` and `core/theme/` instead of raw values.
6. **Route**: add a path in `core/routing/routes.dart` and a `GoRoute` in `app_router.dart`.
7. **Strings**: add keys to all three ARB files.
8. **Tests**: add ViewModel tests (mocktail) and a render case in `test/golden/screens_golden_test.dart`.

## Adding a language

1. Add `lib/core/localization/l10n/app_<code>.arb` with every key from `app_en.arb`.
2. Run `flutter gen-l10n`.
3. Add `Locale('<code>')` to `AppConstants.supportedLocales`.
4. Add the native name and badge in `core/localization/language_names.dart`, and a subtitle case in `language_screen.dart`.
5. iOS: add the Apple code to `CFBundleLocalizations` in `ios/Runner/Info.plist` (for example `zh-Hans`).

> Material comes from `package:material_ui` (Flutter ≥ 3.47). `App` therefore uses `material_ui`'s `GlobalMaterialLocalizations.delegates`, not `AppLocalizations.localizationsDelegates`.

## Environment (`.env`)

```
BASE_URL=https://jsonplaceholder.typicode.com
SOCKET_URL=http://10.0.2.2:3000
```

Plain `http://` and `ws://` are allowed only for local development: on Android through `android/app/src/debug/AndroidManifest.xml`, on iOS through `NSAllowsLocalNetworking`.

## Quality checks

```bash
dart format .
flutter analyze
flutter test                                   # unit tests + screen renders
flutter test --update-goldens --tags golden    # re-render screens after UI changes
flutter build apk --debug
```

The files in `test/golden/goldens/*.png` render each screen at the design size (428×926), using the real fonts and Figma assets, with a fixed clock. Compare them with the Figma frames when you change the UI.
