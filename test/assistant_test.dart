import 'package:flutter_test/flutter_test.dart';
import 'package:rationcheck_ai/engine.dart';
import 'package:rationcheck_ai/assistant.dart';
void main(){
 test('read card only explicit fields',(){final a=readCard('Government of Maharashtra\nPHH\nTotal members: 4\n123456789012');expect(a.category,'PHH');expect(a.members,4);expect(a.state,'Maharashtra');});
 test('do not infer from color or ID',(){final a=readCard('yellow card 123456789012');expect(a.category,isNull);expect(a.members,isNull);});
 test('conflicting categories abstain',(){expect(explicitCategory('PHH AAY'),isNull);});
 test('document needs confirmation',(){final s=Session();final a=Assistant(s);a.acceptCard('Maharashtra PHH Total members: 4');expect(s.audit.category,isNull);a.local('use card');expect(s.audit.entitlement,20);});
 test('question does not change state',(){final s=Session()..lang=Lang.en;final a=Assistant(s);expect(a.local('Can I get ration in another state?'),contains('14445'));expect(s.stage,Stage.category);});
 test('sources retrieved for price',(){final s=Session()..lang=Lang.en;final a=Assistant(s);expect(a.local('Is NFSA grain free?'),contains('2028'));expect(a.sources.first.id,'price');});
 test('out of order facts',(){final s=Session()..lang=Lang.en;final a=Assistant(s);a.local('PHH 4 members in November 2026 whole month receipt 20 kg but I received 15 kg');expect(s.audit.entitlement,20);expect(s.audit.month,'2026-11');expect(s.audit.receiptDifference,5);expect(s.stage,Stage.confirm);});
 test('model must confirm before mutation',(){final s=Session()..lang=Lang.en;final a=Assistant(s);a.model({'reply':'Please confirm','proposal':{'category':'PHH','members':3,'received':-1},'sources':['entitlement','bad']});expect(s.audit.category,isNull);a.local('yes');expect(s.audit.entitlement,15);expect(s.audit.received,isNull);});
 test('model rejection',(){final s=Session();final a=Assistant(s);a.model({'proposal':{'category':'AAY'}});a.local('no');expect(s.audit.category,isNull);});
 test('receipt shows is not a question',(){final s=Session()..lang=Lang.en;final a=Assistant(s);a.local('My receipt shows twenty kilograms but I received fifteen kilograms');expect(s.audit.receiptDifference,5);});
 test('accept labeled receipt and delivery in arbitrary order',(){final s=Session()..lang=Lang.en;final a=Assistant(s);a.local('I got fifteen kilograms');a.local('receipt twenty kilograms');expect(s.audit.receiptDifference,5);});
 test('direct partial collection sets month coverage',(){final s=Session();final a=Assistant(s);a.local('partial collection');expect(s.audit.fullMonth,false);});
 test('redact identifiers',(){expect(redact('number 1234 5678 9012'),isNot(contains('1234')));});
}
