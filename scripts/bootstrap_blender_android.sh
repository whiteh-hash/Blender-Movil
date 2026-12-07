#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-2.0-or-later
set -Eeuo pipefail

BLENDER_REMOTE="${BLENDER_REMOTE:-https://projects.blender.org/blender/blender.git}"
BLENDER_BRANCH="${BLENDER_BRANCH:-android}"
WORK_ROOT="${BLENDER_WORK_ROOT:-$PWD/.work/blender}"
SOURCE_DIR="${BLENDER_SOURCE_DIR:-$WORK_ROOT/source}"
BUILD_DIR="${BLENDER_BUILD_DIR:-$WORK_ROOT/build_android_release}"
BUILD_JOBS="${BLENDER_BUILD_JOBS:-2}"

log() { printf '[blender-movil] %s\n' "$*"; }
die() { printf '[blender-movil] ERROR: %s\n' "$*" >&2; exit 1; }

[[ "$BUILD_JOBS" =~ ^[1-9][0-9]*$ ]] || die "BLENDER_BUILD_JOBS must be a positive integer."

for cmd in git git-lfs cmake ninja python3 java svn; do
  command -v "$cmd" >/dev/null 2>&1 || die "Missing required command: $cmd"
done

git lfs version >/dev/null 2>&1 || die "Git LFS is installed but unavailable."
java -version >/dev/null 2>&1 || die "A working JDK is required."

if [[ -z "${ANDROID_SDK_ROOT:-}${ANDROID_HOME:-}" ]]; then
  log "WARNING: ANDROID_SDK_ROOT/ANDROID_HOME is not set; upstream CMake may still discover a standard SDK location."
fi
if [[ -z "${ANDROID_NDK_ROOT:-}${ANDROID_NDK_HOME:-}" ]]; then
  log "WARNING: ANDROID_NDK_ROOT/ANDROID_NDK_HOME is not set; upstream CMake may still discover a standard NDK location."
fi

mkdir -p "$WORK_ROOT"
if [[ ! -d "$SOURCE_DIR/.git" ]]; then
  log "Cloning Blender branch '$BLENDER_BRANCH' from $BLENDER_REMOTE"
  git clone --branch "$BLENDER_BRANCH" --single-branch "$BLENDER_REMOTE" "$SOURCE_DIR"
else
  log "Using existing Blender checkout at $SOURCE_DIR"
  git -C "$SOURCE_DIR" fetch origin "$BLENDER_BRANCH"
  git -C "$SOURCE_DIR" checkout "$BLENDER_BRANCH"
  git -C "$SOURCE_DIR" pull --ff-only origin "$BLENDER_BRANCH"
fi

cd "$SOURCE_DIR"
log "Updating Blender sources and Android dependency submodule"
make update

log "Building Blender Android binary (release, Ninja, ccache; jobs=$BUILD_JOBS)"
make -j"$BUILD_JOBS" android release ninja ccache

[[ -d "$BUILD_DIR" ]] || die "Expected build directory was not created: $BUILD_DIR"
cd "$BUILD_DIR"

log "Assembling Android APK with Gradle (jobs=$BUILD_JOBS)"
ninja -j"$BUILD_JOBS" gradle_assemble

APK_PATH="$(find . -type f -name '*.apk' -print -quit)"
[[ -n "$APK_PATH" ]] || die "Gradle target completed but no APK was found under $BUILD_DIR"

log "APK created: $BUILD_DIR/$APK_PATH"
log "Build completed. Runtime validation on a physical Android device is still required."
