#!/bin/bash
# 스토어 홍보 이미지 원본 캡처 전체 재촬영: bash app/tool/store_shots/capture_store_set.sh
# 주의: 선택된 시뮬레이터(기본 iPhone 17 Pro)의 passQL 이 캡처용 앱으로 바뀐다 (flutter run 하면 돌아옴)
set -euo pipefail

# 기기 선택: STORE_SHOT_DEVICE(UDID 또는 정확한 기기 이름) > 이름이 "iPhone 17 Pro" 인 시뮬레이터 1대
# 호출자가 다른 세션이 이 시뮬레이터를 쓰지 않는지 먼저 확인해야 한다 (pro-launch 기기 점유)
DEFAULT_DEVICE_NAME="iPhone 17 Pro"
find_device_udid() {
  # 이름이 정확히 일치하는 사용 가능 기기의 UDID (여러 대면 첫 번째)
  xcrun simctl list devices available | grep -E "^ +${1} \(" | head -1 | sed -E 's/.*\(([0-9A-F-]{36})\).*/\1/' || true  # 일치 없음이어도 set -e 로 중단되지 않게
}
UDID_PATTERN='^[0-9A-Fa-f]{8}(-[0-9A-Fa-f]{4}){3}-[0-9A-Fa-f]{12}$'
requested_device="${STORE_SHOT_DEVICE:-}"
if [[ -z "$requested_device" ]]; then
  DEVICE="$(find_device_udid "$DEFAULT_DEVICE_NAME")"
elif [[ "$requested_device" =~ $UDID_PATTERN ]]; then
  DEVICE="$requested_device"
else
  DEVICE="$(find_device_udid "$requested_device")"
fi
if [[ -z "${DEVICE:-}" ]]; then
  echo "캡처 기기를 찾지 못했다 (요청: ${requested_device:-$DEFAULT_DEVICE_NAME}). 사용 가능한 iPhone:" >&2
  xcrun simctl list devices available | grep -E "iPhone" >&2 || true
  echo "STORE_SHOT_DEVICE 에 UDID 또는 정확한 기기 이름을 지정해 다시 실행" >&2
  exit 1
fi
BUNDLE=com.coldredrice.passql
APP_ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
OUT="$APP_ROOT/docs/store/promo/source"
ROUTE_FILE=/tmp/passql_shot_route.txt
CONCEPT=/concept-study/44444444-0000-4000-8000-000000000014

cd "$APP_ROOT"
# 결제 꺼짐: 앱의 PRO 칩·이용권 줄이 찍히지 않게 한다
flutter build ios --simulator -t tool/store_shots/main_shots.dart --dart-define=SHOT_PLAN=off

original_appearance="$(xcrun simctl ui "$DEVICE" appearance)"
restore() {
  xcrun simctl ui "$DEVICE" appearance "$original_appearance"
  xcrun simctl status_bar "$DEVICE" clear
  xcrun simctl terminate "$DEVICE" "$BUNDLE" 2>/dev/null || true
  rm -f "$ROUTE_FILE"
}
trap restore EXIT

xcrun simctl install "$DEVICE" build/ios/iphonesimulator/Runner.app
xcrun simctl status_bar "$DEVICE" override --time 9:41 --batteryState discharging --batteryLevel 100 --cellularBars 4 --wifiBars 3

shot() {
  local name="$1" route="$2" appearance="$3"
  xcrun simctl ui "$DEVICE" appearance "$appearance"
  xcrun simctl terminate "$DEVICE" "$BUNDLE" 2>/dev/null || true
  echo "$route" > "$ROUTE_FILE"
  xcrun simctl launch "$DEVICE" "$BUNDLE" > /dev/null
  # 앱 시작·연출이 끝날 시간 (짧으면 로딩 화면이 찍힘)
  sleep 20
  # simctl 데몬은 Desktop 폴더에 직접 못 쓴다 (권한 거부) > 임시 폴더에 찍고 옮김
  local temp_png="$(mktemp -t passql_shot).png"
  xcrun simctl io "$DEVICE" screenshot --type=png "$temp_png" 2>/dev/null
  mv "$temp_png" "$OUT/$name.png"
  echo "shot $name"
}

shot s1_execute execute-ok dark
shot s2_choices choices-ready dark
shot s3_real_mode real-mode light
shot s4_ai ai-sheet dark
shot s5_trend /exam-trend light
shot s6_stats /stats dark
shot s7_concept "$CONCEPT" dark
shot s7_concept_light "$CONCEPT" light
shot s8_leader /leaderboard light
