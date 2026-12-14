# TabBar ink demo

Compare two synchronized date selectors for [Flutter issue #197905](https://github.com/flutter/flutter/issues/197905). Press and hold just outside the selected date outline. The first row shows the default full-tab ripple. The second uses `clipInkToIndicator: true`. Tapping anywhere in either tab changes the date in both rows.

## Run

Use Flutter with Dart 3.14.3 or later and a POSIX shell with `patch`.

```sh
./setup.sh
flutter test
flutter run -d chrome
```

The proposed API is included as a patch against `material_ui` 1.13.0. The script copies the package sources into `vendor/material_ui` and patches only that local copy. The shared pub cache stays unmodified by the patch.
