set -e

DEVICE_TYPE="${1:-iPhone 17}"
IOS_VERSION="${2:-26.1}"

SIM_NAMES=(
    "BAZEL_TEST_${DEVICE_TYPE}_${IOS_VERSION}"
    "BAZEL_TEST_${DEVICE_TYPE}_${IOS_VERSION}_0"
    "BAZEL_TEST_${DEVICE_TYPE}_${IOS_VERSION}_1"
)

DEVICE_TYPE_ID=$(xcrun simctl list devicetypes | grep "$DEVICE_TYPE" | grep -o 'com.apple.CoreSimulator.SimDeviceType.[^ )]*' | head -1)
RUNTIME_ID=$(xcrun simctl list runtimes | grep "iOS.*$IOS_VERSION" | grep -o 'com.apple.CoreSimulator.SimRuntime.[^ ]*' | head -1)
for SIM_NAME in "${SIM_NAMES[@]}"; do
    echo "$SIM_NAME"
    EXISTING_UDID=$(xcrun simctl list devices | grep -F "$SIM_NAME" | grep -o -E '[0-9A-F]{8}-([0-9A-F]{4}-){3}[0-9A-F]{12}' | head -1)

    if [ -n "$EXISTING_UDID" ]; then
        echo "Simulator already exists ($EXISTING_UDID)"
    else
        EXISTING_UDID=$(xcrun simctl create "$SIM_NAME" "$DEVICE_TYPE_ID" "$RUNTIME_ID")
        echo " Created: $EXISTING_UDID"
    fi

    # Boot if not already booted
    if xcrun simctl list devices | grep "$EXISTING_UDID" | grep -q "Booted"; then
        echo " Already booted."
    else
        echo " Booting..."
        xcrun simctl boot "$EXISTING_UDID"
    fi
    echo ""
done