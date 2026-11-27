import 'package:catalog_app/data/sample_products.dart';
import 'package:catalog_app/main.dart';
import 'package:catalog_app/pages/product_detail_page.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('catalog switches layouts at 600 and 840 logical pixels', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);

    for (final (width, columns) in [
      (320.0, 1),
      (599.0, 1),
      (600.0, 2),
      (839.0, 2),
      (840.0, 3),
      (1400.0, 3),
    ]) {
      tester.view.physicalSize = Size(width, 800);
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      if (columns == 1) {
        expect(find.byType(ListView), findsOneWidget);
        expect(find.byType(GridView), findsNothing);
      } else {
        final grid = tester.widget<GridView>(find.byType(GridView));
        final delegate =
            grid.gridDelegate as SliverGridDelegateWithFixedCrossAxisCount;
        expect(delegate.crossAxisCount, columns);
        expect(find.byType(ListView), findsNothing);
      }
      expect(tester.takeException(), isNull, reason: 'Width: $width');
    }
  });

  testWidgets('list and grid both open the selected product', (tester) async {
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);

    final product = sampleProducts.first;
    for (final width in [390.0, 760.0]) {
      tester.view.physicalSize = Size(width, 800);
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      await tester.tap(find.text(product.name));
      await tester.pumpAndSettle();

      expect(find.byType(ProductDetailPage), findsOneWidget);
      expect(find.byType(SingleChildScrollView), findsOneWidget);
      expect(find.text(product.category), findsOneWidget);
      expect(find.text(product.formattedPrice), findsOneWidget);
      expect(find.text(product.description), findsOneWidget);
      expect(
        tester.widget<Image>(find.byType(Image)).semanticLabel,
        'Photo of ${product.name}',
      );

      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();
    }
  });

  testWidgets('enlarged text and dark mode retain accessible controls', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    for (final width in [320.0, 600.0, 840.0, 1400.0]) {
      tester.view.physicalSize = Size(width, 690);
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'Width: $width');
    }

    final toggle = find.byTooltip('Switch to dark mode');
    final toggleSize = tester.getSize(toggle);
    expect(toggleSize.width, greaterThanOrEqualTo(48));
    expect(toggleSize.height, greaterThanOrEqualTo(48));

    await tester.tap(toggle);
    await tester.pumpAndSettle();
    expect(find.byTooltip('Switch to light mode'), findsOneWidget);
    expect(
      Theme.of(tester.element(find.text('Café menu'))).brightness,
      Brightness.dark,
    );
    expect(tester.takeException(), isNull);
  });
}
