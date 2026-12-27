# Daily News — Flutter (MVVM + Cubit)

News from https://gnews.io with category tabs, dark mode, English/Arabic.

## Run
    flutter create .
    rm test/widget_test.dart
    flutter pub get
    flutter run --dart-define=GNEWS_KEY=your_key

For Android release builds add this to android/app/src/main/AndroidManifest.xml:

    <uses-permission android:name="android.permission.INTERNET"/>
