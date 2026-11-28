# English Alive Tutor Pro Native

Native Capacitor wrapper for the Student Pro web source. The app ID is `com.englishalivetutor.studentpro` and allows the previous Student Plus app to coexist.

## Rebuild the app

1. Check out the web repository next to this directory. Make sure the local web repository contains the commit listed in `web-source.json`. Use a full commit SHA when updating the release.
2. Run `npm ci`, `npm run web:prepare` and `npm run ios:sync`. The web build uses the pinned source and adds provenance to the generated bundle.
3. Open `ios/App/App.xcodeproj` in Xcode. Select the authorized team and the connected iPad, then build and run. The signing setup belongs to the developer environment.

The Android project is scaffolded and shares the same web bundle. Run `npm run android:sync` with a configured Android Studio SDK and JDK. Android build and device tests are a separate milestone.

The bundled student UI connects to the HTTPS EAT Backend and downloads authorized lesson packages and audio from OSS. The web teacher workbench serves its AI lesson generation through its Node server. App Store or Google Play release is a later milestone, following native verification and production authentication.
