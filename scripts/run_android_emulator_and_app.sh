#!/usr/bin/env bash
set -euo pipefail

APP_ID="com.offlinerpgfantasy"

if ! command -v adb >/dev/null 2>&1; then
  echo "adb not found in PATH"
  exit 1
fi

if ! command -v emulator >/dev/null 2>&1; then
  echo "emulator not found in PATH"
  exit 1
fi

pick_running_emulator() {
  adb devices | awk '/^emulator-[0-9]+\s+device$/ {print $1; exit}'
}

EMULATOR_SERIAL="$(pick_running_emulator || true)"

if [[ -z "${EMULATOR_SERIAL}" ]]; then
  AVD_NAME="$(emulator -list-avds | head -n 1)"
  if [[ -z "${AVD_NAME}" ]]; then
    echo "No AVD found. Create one in Android Studio Device Manager first."
    exit 1
  fi

  echo "Starting emulator AVD: ${AVD_NAME}"
  nohup emulator -avd "${AVD_NAME}" >/tmp/offline-rpg-emulator.log 2>&1 &

  for _ in {1..60}; do
    EMULATOR_SERIAL="$(pick_running_emulator || true)"
    if [[ -n "${EMULATOR_SERIAL}" ]]; then
      break
    fi
  done

  if [[ -z "${EMULATOR_SERIAL}" ]]; then
    echo "Timed out waiting for emulator to appear in adb devices"
    exit 1
  fi
fi

echo "Using emulator: ${EMULATOR_SERIAL}"
adb -s "${EMULATOR_SERIAL}" wait-for-device

for _ in {1..120}; do
  BOOT_COMPLETED="$(adb -s "${EMULATOR_SERIAL}" shell getprop sys.boot_completed 2>/dev/null | tr -d '\r')"
  if [[ "${BOOT_COMPLETED}" == "1" ]]; then
    break
  fi

done

BOOT_COMPLETED="$(adb -s "${EMULATOR_SERIAL}" shell getprop sys.boot_completed 2>/dev/null | tr -d '\r')"
if [[ "${BOOT_COMPLETED}" != "1" ]]; then
  echo "Timed out waiting for emulator boot completion"
  exit 1
fi

export JAVA_HOME="$(/usr/libexec/java_home -v 21)"
./gradlew :app:installDebug

adb -s "${EMULATOR_SERIAL}" shell monkey -p "${APP_ID}" -c android.intent.category.LAUNCHER 1 >/dev/null

echo "Installed and launched ${APP_ID} on ${EMULATOR_SERIAL}"
