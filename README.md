# testtest123 (Hello World iOS)

A minimal SwiftUI "Hello, World!" app, built into an **unsigned IPA** by GitHub Actions so it can be installed with LiveContainer or SideStore. No Mac and no paid Apple Developer account needed.

## How it works

- `project.yml` describes the app for [XcodeGen](https://github.com/yonaskolb/XcodeGen). The `.xcodeproj` is generated in CI, not committed.
- `Sources/` holds the Swift code.
- `.github/workflows/build-ipa.yml` runs on a GitHub macOS runner on every push to `main` (or manually from the Actions tab). It:
  1. generates the Xcode project,
  2. builds for `iphoneos` with code signing turned off,
  3. zips `Payload/HelloWorld.app` into `HelloWorld.ipa`,
  4. uploads it as a workflow artifact and to the `latest` release.

## Getting the IPA

Download `HelloWorld.ipa` from the **latest** release:

```
https://github.com/jakub362/testtest123/releases/latest/download/HelloWorld.ipa
```

Then open it in LiveContainer (or SideStore), which signs it with its own certificate.

## Building locally on a Mac

```
xcodegen generate
open HelloWorld.xcodeproj
```
