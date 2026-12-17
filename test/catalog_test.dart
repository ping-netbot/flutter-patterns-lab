import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:patterns_lab/di.dart';
import 'package:patterns_lab/patterns_app.dart';
import 'package:patterns_lab/domain/load_catalog.dart';
import 'package:patterns_lab/domain/catalog_repository.dart';
import 'package:patterns_lab/domain/catalog_item.dart';
import 'package:patterns_lab/presentation/catalog_cubit.dart';

void main() {
  test('DI wires three local catalog records', () async {
    final di = configureDependencies();
    expect(await di<LoadCatalog>()(), hasLength(3));
    await di.reset();
  });
  test('Cubit emits a recoverable failure when loading fails', () async {
    final cubit = CatalogCubit(LoadCatalog(FailingRepository()));
    await cubit.fetch();
    expect(cubit.state.failed, isTrue);
    await cubit.close();
  });
  testWidgets('Displays the loaded catalog', (tester) async {
    await tester.pumpWidget(PatternsApp(di: configureDependencies()));
    await tester.pumpAndSettle();
    expect(find.text('Networking checklist'), findsOneWidget);
    expect(find.text('SQL constraint checklist'), findsOneWidget);
  });
  testWidgets('Catalog screenshot', (tester) async {
    final path = Platform.environment['LAB_FONT'];
    if (path == null) return;
    final font = FontLoader('LabSans')
      ..addFont(
        Future.value(ByteData.sublistView(File(path).readAsBytesSync())),
      );
    await font.load();
    tester.view.physicalSize = const Size(430, 780);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      PatternsApp(di: configureDependencies(), fontFamily: 'LabSans'),
    );
    await tester.pumpAndSettle();
    expect(find.text('Mobile release notes'), findsOneWidget);
    await expectLater(
      find.byType(PatternsApp),
      matchesGoldenFile('../docs/catalog-ui.png'),
    );
  });
}

class FailingRepository implements CatalogRepository {
  @override
  Future<List<CatalogItem>> fetchItems() async => throw StateError('demo');
}
