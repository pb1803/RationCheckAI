import 'package:flutter_test/flutter_test.dart';
import 'package:rationcheck_ai/main.dart';
void main(){testWidgets('keyless start screen',(tester)async{await tester.pumpWidget(const RationApp());expect(find.text('RationCheck AI'),findsOneWidget);expect(find.text('दाबा आणि बोला'),findsOneWidget);});}
