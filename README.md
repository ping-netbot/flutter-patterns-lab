# 15112 | Architecture Lab

```sh
flutter pub get
flutter run -d chrome
flutter analyze
flutter test
dart run bin/demo.dart all
```

The command-line demo shows a builder with the phone omitted, three concrete shapes via a factory, and two calls returning the same singleton. The payment exercise is local and does not collect card data or charge money. `PaymentProcessor` handles amount validation (single responsibility), and new `PaymentMethod` strategies can be added without changing the processor (open/closed). Either cash or credit can replace the other in the processor under the same contract (substitution). The interface exposes only `pay` (segregation), and the facade and processor depend on the injected abstraction (inversion).

The Flutter app has domain entities, a repository interface and a load use case. The data layer maps a bundled local source to domain models. GetIt wires the source, repository, use case and Cubit; BlocBuilder reads loading, failure, empty or loaded state. No service account or remote API is needed.

`docs/` has the real CLI transcript, console captures, payment source capture, tool results and a Flutter widget-test render of the fetched catalog. The UI image is not a physical-device screenshot. To rerun the golden assertion, set `LAB_FONT` to a DejaVuSans.ttf path. The test uses the bundled source, not sample markup substituted for the app.
