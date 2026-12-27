# Daily News — Flutter (MVVM + Cubit)

News from https://gnews.io with category tabs, dark mode, English/Arabic.

## Run
    flutter create .
    rm test/widget_test.dart
    flutter pub get
    cp lib/secrets.example.dart lib/secrets.dart   # then put your key in it
    flutter run

For Android release builds add this to android/app/src/main/AndroidManifest.xml:

    <uses-permission android:name="android.permission.INTERNET"/>
