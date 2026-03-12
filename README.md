# NY Post iOS – Maestro UI tests

Maestro UI test automation for the NY Post iOS app. This repo contains flows, subflows, and suites only (no app source).

## Prerequisites

- [Maestro](https://maestro.mobile.dev/) installed
- [Allure](https://docs.qameta.io/allure/) (optional, for reports when using `run.sh`)
- iOS Simulator or device with the NY Post app installed

## Configuration

Test credentials are loaded from environment variables (e.g. for login flows).

1. Copy the example env file and fill in your values:
   ```bash
   cp nyp/.maestro/config/.env.example nyp/.maestro/config/.env
   ```
2. Edit `nyp/.maestro/config/.env` and set:
   - `NYP_EMAIL` – test account email
   - `NYP_PASSWORD` – test account password

**Do not commit `.env`**; keep it local or use CI secrets.

## Run from GitHub (fresh clone)

To run at least one flow using the repo from GitHub:

1. **Clone the repo**
   ```bash
   git clone git@github.com:jricardonique/automation-tests-ios.git
   cd automation-tests-ios
   ```

2. **Install Maestro** (if needed): [maestro.mobile.dev](https://maestro.mobile.dev/)

3. **Have the NY Post app** installed on your iOS Simulator or device (bundle ID `com.nypost.iphone.enterprise` for smoke).

4. **Run one flow or the smoke suite**
   - **Smoke suite** (launches app once, then runs all smoke flows):
     ```bash
     cd nyp/.maestro
     ./run.sh suites/smoke.yaml
     ```
   - **Single flow** (app must already be open and past onboarding):
     ```bash
     cd nyp/.maestro
     ./run.sh flows/article/article_reading.yaml
     ```

   For flows that need login (e.g. sports plus), create `nyp/.maestro/config/.env` from `.env.example` and set `NYP_EMAIL` and `NYP_PASSWORD`. Otherwise `run.sh` works without `.env`.

## Running tests

### Smoke suite (recommended)

Installs/launches the app once, skips onboarding once, then runs all smoke flows without reinstalling:

```bash
cd nyp/.maestro
./run.sh suites/smoke.yaml
```

Reports are generated in `allure-report/` and opened automatically.

### Single flow (debugging)

Individual flows **do not** launch the app or run onboarding. Before running one flow:

1. **Either** launch the app and complete onboarding yourself, then run:
   ```bash
   cd nyp/.maestro
   ./run.sh flows/article/article_reading.yaml
   ```
2. **Or** run onboarding first, then your flow (app stays open):
   ```bash
   ./run.sh subflows/skip_onboarding_legacy.yaml
   ./run.sh flows/article/article_reading.yaml
   ```

### Running without the wrapper script

If you prefer not to use `run.sh`:

```bash
# Smoke suite (ensure .env is sourced or pass -e NYP_EMAIL=... -e NYP_PASSWORD=...)
maestro test --env NYP_EMAIL=your@email.com --env NYP_PASSWORD=xxx nyp/.maestro/suites/smoke.yaml

# Single flow (app must already be launched and past onboarding if needed)
maestro test nyp/.maestro/flows/article/article_reading.yaml
```

## Layout

| Path | Purpose |
|------|--------|
| `nyp/.maestro/suites/` | Suite definitions (e.g. `smoke.yaml`, `regression.yaml`) |
| `nyp/.maestro/flows/` | Feature flows (article, auth, feed, navigation, etc.) |
| `nyp/.maestro/subflows/` | Reusable steps (login, onboarding skip, paywall dismiss, etc.) |
| `nyp/.maestro/config/` | Config and `.env` (create from `.env.example`) |
| `nyp/.maestro/run.sh` | Runs Maestro with env from `.env` and Allure report |

## App bundle IDs

- **Enterprise:** `com.nypost.iphone.enterprise` (used by smoke and most flows)
- **Store:** `com.nypost.iphone` (used by `top_stories_feed` and `latest_stories_feed`)

Install the build you want to test before running the suite.
