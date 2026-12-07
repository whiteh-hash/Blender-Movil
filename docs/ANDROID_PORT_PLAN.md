# Android port: technical plan

## Verified upstream starting point

The Blender project has published Android build instructions for its experimental `android` branch. The documented build path is:

1. Use a Linux or macOS build host.
2. Install Android NDK, Android Platform Tools (ADB), and a modern JDK.
3. Check out Blender's `android` branch.
4. Run `make update` to obtain the precompiled Android dependency submodule.
5. Run `make android release ninja ccache` to build the Android Blender binary.
6. In the generated `../build_android_release` directory, run `ninja gradle_assemble` to assemble the APK.

The upstream notes also describe separate `android-demo` and `android-demo-with-files` branches. These are candidates for later UI/interaction evaluation, not assumed production-ready foundations.

References:
- https://notes.blender.org/s/NCSKv4Bvvy
- https://projects.blender.org/blender/blender/pulls/164188
- https://projects.blender.org/blender/blender/pulls/164424

## Project decision

Do not reimplement Blender's geometry, dependency graph, Python integration, or rendering engine. Start from the upstream Android platform work and maintain project-specific Android integration and UX separately.

The first technical milestone is a reproducible ARM64 Android APK build from the upstream branch. The first product milestone is launching that APK and verifying actual 3D viewport interaction on a physical Android device.

## Host and device roles

- **Build host:** Linux or macOS with Git, Git LFS, Subversion, CMake/Ninja, Python, JDK, Android SDK and NDK. The upstream instructions currently document these host platforms.
- **Target ABI:** `arm64-v8a` first.
- **First test device:** Redmi A5, 3 GB RAM, Android 15. This is a constrained validation target, not a promise that every desktop feature or heavy render workload will be usable.
- **No-PC constraint:** the user's phone is not assumed to be a viable full Blender build host. The initial reproducible build should run on GitHub-hosted Linux infrastructure; device testing and installation are separate steps.

## Milestones

### M0 — Repository and build bootstrap
- [x] Record upstream Android build route.
- [x] Add a script that checks prerequisites and runs the documented build commands.
- [ ] Validate the script against the current upstream Android branch on a Linux runner.

### M1 — First APK
- [ ] Complete upstream dependency update.
- [ ] Build the Android ARM64 binary.
- [ ] Assemble the Gradle APK.
- [ ] Store build logs and APK as CI artifacts.

### M2 — Device validation
- [ ] Install on a physical ARM64 Android device.
- [ ] Confirm application launch, viewport creation, touch input, and basic scene interaction.
- [ ] Record crashes, memory use, thermal behavior, and unsupported features.

### M3 — Product UX
- [ ] Evaluate the upstream Android demo branch for touch gestures and tablet defaults.
- [ ] Implement the approved Blender-Movil mockup as a real interface, preserving Blender's actual workspace and editor functionality where feasible.
- [ ] Keep UI-only prototypes clearly separated from engine-backed features.

## Important constraints

- The upstream Android port is experimental; do not describe it as an official stable Android release.
- A successful native engine build is not the same as a usable APK; APK assembly is a separate step.
- A successful APK build is not proof of runtime compatibility on the Redmi A5.
- Large dependency builds may exceed ordinary CI time limits. Build caching and artifact retention will be evaluated after the first measured run.
- The first target is a minimal working Blender Android app, not full desktop feature parity.
