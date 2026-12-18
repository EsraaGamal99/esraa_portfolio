# Esraa Gamal — Flutter Web Portfolio

Personal portfolio built with Flutter Web, following the structure: feature-first Clean Architecture,
Cubit (flutter_bloc), get_it, easy_localization (EN / AR with RTL) and flutter_gen.

## Getting started

```bash
# 1. Generate the platform folder (web only) inside this directory
flutter create . --platforms=web --project-name esraa_portfolio

# 2. Install dependencies
flutter pub get

# 3. (Optional) regenerate typed assets (lib/gen/) — a ready version is already included
dart run build_runner build --delete-conflicting-outputs

# 4. Run
flutter run -d chrome

# 5. Tests
flutter test

# 6. Release build
flutter build web --release
```

Deploying to GitHub Pages: `flutter build web --release --base-href /<repo-name>/`
then publish `build/web`.

## Architecture

```
lib/
├── core/                       # Shared infrastructure
│   ├── constants/              # App constants + contact links
│   ├── cubit/locale/           # LocaleCubit (EN/AR toggle, persisted)
│   ├── di/                     # get_it registrations
│   ├── extensions/             # navigation, theme, locale, spacing helpers
│   ├── helper/                 # AppBlocObserver
│   ├── routing/                # Routes + AppRouter (fade transitions)
│   ├── services/               # LocaleService
│   ├── theme/                  # Palette (lavender + mint) and typography
│   ├── translations/           # Typed i18n keys
│   ├── utils/                  # Responsive breakpoints, url launcher, prefs
│   └── widgets/                # Buttons, chips, phone frame, painters…
├── features/
│   └── portfolio/
│       ├── data/
│       │   ├── data_sources/   # Loads assets/data/portfolio.json
│       │   ├── models/         # Project, Experience, SkillGroup, Stat…
│       │   └── repositories/
│       └── presentation/
│           ├── cubit/          # PortfolioCubit (Initial/Loading/Success/Error)
│           ├── screens/        # PortfolioScreen, ProjectDetailsScreen
│           └── widgets/        # Hero, projects, tech, experience, contact…
└── gen/                        # flutter_gen typed assets
```

## Editing content

All projects, skills, experience and stats live in `assets/data/portfolio.json`
(bilingual fields: `titleEn` / `titleAr`, …). UI strings are in `assets/lang/en.json` and `ar.json`.

- **Add / replace screenshots:** drop images in `assets/images/` and list them in the project's `images` array.
  `framedScreens: true` puts raw app screens inside a phone frame; `false` shows store images as-is.
- **ECMPP desktop:** no screenshots were provided, so a drawn desktop mock is shown while `images` is empty.
- **Photo:** `assets/images/esraa_cutout.png` (transparent background).

## Notes

- Fonts (Playfair Display, Poppins; Amiri and Cairo for Arabic) are fetched at runtime by `google_fonts`.
- The CV is bundled at `assets/files/Esraa_Gamal_CV.pdf`.
