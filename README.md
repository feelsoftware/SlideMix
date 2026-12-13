## SlideMix - movie maker application
Cross platform movie maker.

<a href='https://play.google.com/store/apps/details?id=com.feelsoftware.slidemix'><img alt='Get it on Google Play' src='https://github.com/feelsoftware/SlideMix/raw/main/readme/get_gp.webp' height=64/></a>&ensp;<a href='https://apps.apple.com/app/slidemix/id6449174376'><img alt='Download on the App Store' src='https://github.com/feelsoftware/SlideMix/raw/main/readme/get_as.webp' height=64/></a>

Slideshow creation from images and thumbnail generation are done by [FFmpegKit](https://github.com/arthenica/ffmpeg-kit).

------------



### Splash screen
<img src="https://github.com/feelsoftware/SlideMix/raw/main/readme/android/splash.webp" width="180" height="390" />&ensp;<img src="https://github.com/feelsoftware/SlideMix/raw/main/readme/ios/splash.webp" width="180" height="390" />

Splash screen is showing while the app is initializing.


------------



### [Welcome screen](https://github.com/feelsoftware/SlideMix/blob/main/lib/welcome "Welcome screen")
<img src="https://github.com/feelsoftware/SlideMix/raw/main/readme/android/welcome.webp" width="180" height="390" />&ensp;<img src="https://github.com/feelsoftware/SlideMix/raw/main/readme/ios/welcome.webp" width="180" height="390" />

Show the first time after opening the app and until the first movie is created.


------------



### [Movies screen](https://github.com/feelsoftware/SlideMix/blob/main/lib/movies "Movies")
<img src="https://github.com/feelsoftware/SlideMix/raw/main/readme/android/movies.webp" width="180" height="390" />&ensp;<img src="https://github.com/feelsoftware/SlideMix/raw/main/readme/ios/movies.webp" width="180" height="390" />

List of generated movies, draft projects are shown on top.



------------



### [Creation flow](https://github.com/feelsoftware/SlideMix/tree/main/lib/creation "Creation flow")
<img src="https://github.com/feelsoftware/SlideMix/raw/main/readme/android/creation/creation.webp" width="180" height="390" /> <img src="https://github.com/feelsoftware/SlideMix/raw/main/readme/android/creation/source.webp" width="180" height="390" /> <img src="https://github.com/feelsoftware/SlideMix/raw/main/readme/android/creation/effects.webp" width="180" height="390" />

<img src="https://github.com/feelsoftware/SlideMix/raw/main/readme/android/creation/transactions.webp" width="180" height="390" /> <img src="https://github.com/feelsoftware/SlideMix/raw/main/readme/android/creation/orientation.webp" width="180" height="390" /> <img src="https://github.com/feelsoftware/SlideMix/raw/main/readme/android/creation/scale.webp" width="180" height="390" /> <img src="https://github.com/feelsoftware/SlideMix/raw/main/readme/android/creation/slide_duration.webp" width="180" height="390" />

Pick media from Gallery or Camera and apply different transactions.

<img src="https://github.com/feelsoftware/SlideMix/raw/main/readme/ios/creation/creation.webp" width="180" height="390" /> <img src="https://github.com/feelsoftware/SlideMix/raw/main/readme/ios/creation/source.webp" width="180" height="390" /> <img src="https://github.com/feelsoftware/SlideMix/raw/main/readme/ios/creation/effects.webp" width="180" height="390" />

<img src="https://github.com/feelsoftware/SlideMix/raw/main/readme/ios/creation/transactions.webp" width="180" height="390" /> <img src="https://github.com/feelsoftware/SlideMix/raw/main/readme/ios/creation/orientation.webp" width="180" height="390" /> <img src="https://github.com/feelsoftware/SlideMix/raw/main/readme/ios/creation/scale.webp" width="180" height="390" /> <img src="https://github.com/feelsoftware/SlideMix/raw/main/readme/ios/creation/slide_duration.webp" width="180" height="390" />

------------


### [Preview screen](https://github.com/feelsoftware/SlideMix/tree/main/lib/preview "Preview screen")

<img src="https://github.com/feelsoftware/SlideMix/raw/main/readme/android/preview/preview.webp" width="180" height="390" /> <img src="https://github.com/feelsoftware/SlideMix/raw/main/readme/android/preview/actions.webp" width="180" height="390" />&ensp;<img src="https://github.com/feelsoftware/SlideMix/raw/main/readme/ios/preview/preview.webp" width="180" height="390" /> <img src="https://github.com/feelsoftware/SlideMix/raw/main/readme/ios/preview/actions.webp" width="180" height="390" />

Preview your generated movie. [Share](https://github.com/feelsoftware/SlideMix/blob/main/lib/preview/widget/preview_share_dialog.dart "Share") as a file.

## 🚀 App Store Release Automation

SlideMix uses [`app-store-release-cli`](https://github.com/vitoksmile/app-store-release-cli) to automate App Store Connect releases, TestFlight build linking, and multi-language store metadata synchronization.

- 📖 **Complete Guide**: See [RELEASE.md](RELEASE.md)
- 🤖 **Agent Instructions**: See [AGENTS.md](AGENTS.md)
- 📝 **Store Copy (English & Ukrainian)**: [ios/app_store_metadata.csv](ios/app_store_metadata.csv)