import 'package:flutter_test/flutter_test.dart';
import 'package:dsm_remote/main.dart';

void main() {
  testWidgets('DSM Remote home screen renders', (tester) async {
    await tester.pumpWidget(const DsmRemoteApp());

    expect(find.text('DSM Remote'), findsOneWidget);
    expect(find.text('Remote access,\\nmade simple.'), findsOneWidget);
    expect(find.text('Connect to your PC'), findsOneWidget);
    expect(find.text('Connect to PC'), findsOneWidget);
  });
}
