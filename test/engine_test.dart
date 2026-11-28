import 'package:flutter_test/flutter_test.dart';
import 'package:rationcheck_ai/engine.dart';
Session complete({bool full=true,String card='PHH',String recorded='20',String received='15'}){final s=Session()..lang=Lang.en;s.handle(card);if(card=='PHH')s.handle('four');s.handle('November 2026');s.handle(recorded);s.handle(received);s.handle(full?'yes':'no');expect(s.stage,Stage.confirm);s.handle('yes');return s;}
void main(){
test('PHH and AAY',(){expect(complete().audit.entitlement,20);expect(complete(card:'AAY',recorded:'35',received:'30').audit.entitlement,35);});
test('mixed Marathi receipt',(){final s=Session();s.handle('माझ्या receipt वर twenty किलो आहे पण fifteen किलो मिळाले');expect(s.audit.recorded,20);expect(s.audit.received,15);s.handle('पीएचएच');s.handle('चार');s.handle('नोव्हेंबर २०२६');s.handle('हो');s.handle('हो');expect(s.audit.receiptDifference,5);expect(s.isResult,true);});
test('partial month',(){expect(complete(full:false).audit.monthlyDifference,isNull);});
test('ambiguous quantity',(){final s=Session();s.handle('PHH');s.handle('four');s.handle('2026-11');s.handle('15 or 50');expect(s.audit.recorded,isNull);});
test('correction and reconfirmation',(){final s=complete();s.handle('correct received to seventeen');expect(s.stage,Stage.confirm);s.handle('yes');expect(s.audit.receiptDifference,3);s.handle('generate report');expect(s.reportRequested,true);});
test('unknown category',(){final s=Session();s.handle('unknown');expect(s.audit.entitlement,isNull);});
test('decimal and zero',(){expect(complete(received:'15.5').audit.receiptDifference,4.5);expect(complete(received:'0').audit.receiptDifference,20);});
test('negative and invalid members',(){final s=Session();s.handle('PHH');s.handle('2.5');expect(s.audit.members,isNull);s.handle('four');s.handle('2026-11');s.handle('-5');expect(s.audit.recorded,isNull);});
test('excess',(){expect(complete(received:'21').audit.receiptDifference,-1);});
test('Hindi',(){final s=Session()..lang=Lang.hi;s.handle('अंत्योदय');s.handle('नवंबर २०२६');s.handle('पैंतीस');s.handle('तीस');s.handle('हाँ');s.handle('हाँ');expect(s.audit.receiptDifference,5);});
test('reset',(){final s=complete();s.handle('पुन्हा सुरू');expect(s.audit.entitlement,isNull);});
}
