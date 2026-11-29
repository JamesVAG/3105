#!/usr/bin/env bash
# Build script for 777 (called by .github/workflows/build-777.yml)
set -x
xcodebuild -version
xcodebuild -list -project ThreeOneOSFive.xcodeproj
xcodebuild build \
  -project ThreeOneOSFive.xcodeproj \
  -scheme ThreeOneOSFive \
  -configuration Release \
  -sdk iphoneos \
  -destination "generic/platform=iOS" \
  -derivedDataPath "$PWD/build/DD" \
  CODE_SIGNING_ALLOWED=NO CODE_SIGNING_REQUIRED=NO CODE_SIGN_IDENTITY=""
