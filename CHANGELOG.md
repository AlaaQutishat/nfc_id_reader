## Unreleased

* No longer writes identity data (MRZ text, document number, holder name) to the
  device log on Dart, iOS and Android.
* Updated `google_mlkit_text_recognition` to `^0.15.1` (ML Kit 9). Fixes an iOS
  crash in apps that also link GoogleUtilities 8, such as those using Firebase.
  Apps now need an iOS deployment target of 15.5 or later.

## 0.0.2

* Updated README with comprehensive documentation and usage examples.

## 0.0.1

* Initial release of the NFC ID and ePassport reader plugin.
