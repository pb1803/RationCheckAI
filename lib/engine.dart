enum Lang { mr, hi, en }
enum Stage { category, members, month, recorded, received, fullMonth, confirm, result, report }
String tr(Lang l,String e,String h,String m)=>switch(l){Lang.en=>e,Lang.hi=>h,Lang.mr=>m};
const ruleSource='https://mahafood.gov.in/en/national-food-security-act-2013/';
const grievanceSource='https://mahafood.gov.in/en/grievance-redressal/';
const words=<String,int>{'zero':0,'one':1,'two':2,'three':3,'four':4,'five':5,'six':6,'seven':7,'eight':8,'nine':9,'ten':10,'eleven':11,'twelve':12,'thirteen':13,'fourteen':14,'fifteen':15,'sixteen':16,'seventeen':17,'eighteen':18,'nineteen':19,'twenty':20,'thirty':30,'forty':40,'fifty':50,'sixty':60,'seventy':70,'eighty':80,'ninety':90,'शून्य':0,'एक':1,'दो':2,'दोन':2,'तीन':3,'चार':4,'पांच':5,'पाँच':5,'पाच':5,'छह':6,'सहा':6,'सात':7,'आठ':8,'नौ':9,'नऊ':9,'दस':10,'दहा':10,'ग्यारह':11,'अकरा':11,'बारह':12,'बारा':12,'तेरह':13,'तेरा':13,'चौदह':14,'चौदा':14,'पंद्रह':15,'पंधरा':15,'पन्द्रह':15,'सोलह':16,'सोळा':16,'सत्रह':17,'सतरा':17,'अठारह':18,'अठरा':18,'उन्नीस':19,'एकोणीस':19,'बीस':20,'वीस':20,'पच्चीस':25,'पंचवीस':25,'तीस':30,'पैंतीस':35,'पस्तीस':35,'चालीस':40,'चाळीस':40,'पचास':50,'पन्नास':50,'साठ':60,'सत्तर':70,'अस्सी':80,'ऐंशी':80,'नब्बे':90,'नव्वद':90};
String normalize(String s){s=s.toLowerCase().trim();for(var i=0;i<10;i++){s=s.replaceAll('०१२३४५६७८९'[i],'$i');}return s.replaceAll(RegExp(r'[,!?।;:]'),' ').replaceAll(RegExp(r'\s+'),' ').trim();}
List<double> quantities(String s){final tokens=normalize(s).split(' ');final out=<double>[];for(var i=0;i<tokens.length;i++){final token=tokens[i].replaceAll(RegExp(r'^\.|\.$'),'');final m=RegExp(r'^(-?\d+(?:\.\d+)?)(?:kg|kgs|किलो)?$').firstMatch(token);if(m!=null){out.add(double.parse(m.group(1)!));continue;}final n=words[token];if(n==null)continue;if(n>=20&&n%10==0&&i+1<tokens.length&&RegExp(r'^(one|two|three|four|five|six|seven|eight|nine)$').hasMatch(tokens[i+1])){out.add((n+words[tokens[++i]]!).toDouble());}else{out.add(n.toDouble());}}return out;}
String kg(double n)=>n==n.roundToDouble()?n.toInt().toString():n.toStringAsFixed(2).replaceFirst(RegExp(r'0$'),'');
class Audit {
 String? category,month;
 int? members;
 double? recorded,received;
 bool? fullMonth;
 double? get entitlement=>category=='AAY'?35.0:category=='PHH'&&members!=null?5.0*members!:null;
 double? get receiptDifference=>recorded!=null&&received!=null?recorded!-received!:null;
 double? get monthlyDifference=>fullMonth==true&&entitlement!=null&&received!=null?entitlement!-received!:null;
}
class Session {
 Lang lang=Lang.mr;
 Stage stage=Stage.category;
 Audit audit=Audit();
 bool reportRequested=false;
 bool get isResult=>stage==Stage.result||stage==Stage.report;
 String t(String e,String h,String m)=>tr(lang,e,h,m);
 String get greeting=>t('Hello! Tell me about your Maharashtra ration.','नमस्ते! महाराष्ट्र में मिले राशन के बारे में बताइए।','नमस्कार! महाराष्ट्रात मिळालेल्या रेशनबद्दल सांगा.');
 String get prompt=>switch(stage){
 Stage.category=>t('Is your ration card PHH or AAY? Say unknown if you are unsure.','आपका राशन कार्ड पीएचएच है या अंत्योदय? पता न हो तो बताएं।','तुमचे रेशन कार्ड पीएचएच आहे की अंत्योदय? माहीत नसल्यास सांगा.'),
 Stage.members=>t('How many eligible people are on the card?','कार्ड पर कितने पात्र सदस्य हैं?','कार्डावर किती पात्र सदस्य आहेत?'),
 Stage.month=>t('Which month and year? For example November 2026.','किस महीने का राशन? जैसे नवंबर 2026।','कोणता महिना आणि वर्ष? उदा. नोव्हेंबर 2026.'),
 Stage.recorded=>t('How many kilograms are on the receipt?','पावती पर कितने किलो दर्ज हैं?','पावतीवर किती किलो नोंदले आहेत?'),
 Stage.received=>t('How many kilograms did you actually receive for the same period?','उसी अवधि में वास्तव में कितने किलो मिले?','त्याच कालावधीत प्रत्यक्ष किती किलो मिळाले?'),
 Stage.fullMonth=>t('Do these totals cover all collections for the whole month? Yes or no.','क्या यह पूरे महीने की सभी किस्तों का कुल है? हाँ या नहीं।','हा पूर्ण महिन्याचा सर्व फेऱ्यांचा एकूण हिशोब आहे का? हो किंवा नाही.'),
 Stage.confirm=>summary(),
 Stage.result=>resultText(),
 Stage.report=>t('Your report is ready. Review before sharing.','आपकी रिपोर्ट तैयार है। साझा करने से पहले जाँच लें।','तुमचा अहवाल तयार आहे. पाठवण्यापूर्वी तपासा.'),
 };
 String summary(){final a=audit;final fields='${a.category}, ${a.month}, ${a.members??"—"}';return t('Confirm $fields, receipt ${kg(a.recorded!)} kg, received ${kg(a.received!)} kg, full month ${a.fullMonth==true?"yes":"no"}. Correct?','$fields, पावती ${kg(a.recorded!)} किलो, प्राप्त ${kg(a.received!)} किलो, पूरा महीना ${a.fullMonth==true?"हाँ":"नहीं"}। सही है?','$fields, पावती ${kg(a.recorded!)} किलो, प्रत्यक्ष ${kg(a.received!)} किलो, पूर्ण महिना ${a.fullMonth==true?"हो":"नाही"}. बरोबर आहे का?');}
 String resultText(){final a=audit;final d=a.receiptDifference!;final m=a.monthlyDifference;final e=kg(a.entitlement!);final ds=kg(d.abs());final ms=m==null?'':kg(m.abs());final receipt=d>0?t('Reported receipt shortfall: $ds kg.','पावती से $ds किलो कम मिलने की सूचना है।','पावतीपेक्षा $ds किलो कमी मिळाल्याची नोंद आहे.'):d<0?t('Reported received exceeds receipt by $ds kg. Review values.','पावती से $ds किलो अधिक बताया गया। जाँचें।','पावतीपेक्षा $ds किलो अधिक सांगितले आहे. तपासा.'):t('Reported receipt and received quantities match.','पावती और प्राप्त मात्रा समान हैं।','पावती आणि प्रत्यक्ष मात्रा जुळतात.');
 final monthly=m==null?t('Monthly shortfall cannot be assessed for partial collections.','आंशिक वितरण से पूरे महीने की कमी तय नहीं होगी।','अंशतः वाटपावरून महिन्याची तूट ठरवता येत नाही.'):m>0?t('Reported monthly shortfall: $ms kg.','महीने में $ms किलो कमी बताई गई है।','महिन्यात $ms किलो तूट नोंदवली आहे.'):m<0?t('Reported receipt exceeds base monthly entitlement by $ms kg.','मासिक मूल हक से $ms किलो अधिक बताया गया है।','मासिक मूळ हक्कापेक्षा $ms किलो अधिक नोंद आहे.'):t('Monthly total matches base entitlement.','महीने की मात्रा मूल हक से मिलती है।','महिन्याची मात्रा मूळ हक्काशी जुळते.');
 return t('Base monthly entitlement: $e kg.','मासिक मूल हक: $e किलो।','मासिक मूळ हक्क: $e किलो.')+' '+receipt+' '+monthly+' '+t('Not proof of fraud. Say generate report or correct received.','यह धोखाधड़ी का प्रमाण नहीं है। रिपोर्ट बनाओ या सुधार बताएं।','हा गैरव्यवहाराचा पुरावा नाही. अहवाल तयार करा किंवा दुरुस्ती सांगा.');}
 bool has(String s,List<String> w)=>w.any(s.contains);
 bool yes(String s)=>s=='correct'||s=='confirm'||RegExp(r'^(yes|okay|ok|हाँ|हां|सही|हो|होय|बरोबर)(\s|$)').hasMatch(s);
 bool no(String s)=>RegExp(r'^(no|नहीं|नही|नाही|नको)(\s|$)').hasMatch(s);
 void advance(){if(audit.category==null){stage=Stage.category;}else if(audit.category=='PHH'&&audit.members==null){stage=Stage.members;}else if(audit.month==null){stage=Stage.month;}else if(audit.recorded==null){stage=Stage.recorded;}else if(audit.received==null){stage=Stage.received;}else if(audit.fullMonth==null){stage=Stage.fullMonth;}else{stage=Stage.confirm;}}
 String invalid()=>t('I did not understand clearly. Repeat only the requested detail.','यह साफ नहीं समझा। केवल माँगी गई जानकारी दोहराएँ।','हे स्पष्ट समजले नाही. फक्त विचारलेली माहिती पुन्हा सांगा.')+' '+prompt;
 String ambiguous()=>t('I heard multiple quantities. Say only the correct number.','एक से अधिक मात्रा सुनी। केवल सही संख्या बोलें।','एकापेक्षा जास्त संख्या ऐकू आल्या. फक्त योग्य संख्या सांगा.')+' '+prompt;
 String? parseMonth(String s){const months=[['january','जनवरी','जानेवारी'],['february','फरवरी','फेब्रुवारी'],['march','मार्च'],['april','अप्रैल','एप्रिल'],['may','मई','मे'],['june','जून'],['july','जुलाई','जुलै'],['august','अगस्त','ऑगस्ट'],['september','सितंबर','सप्टेंबर'],['october','अक्टूबर','ऑक्टोबर'],['november','नवंबर','नवम्बर','नोव्हेंबर'],['december','दिसंबर','डिसेंबर']];final iso=RegExp(r'\b(20\d\d)-(0[1-9]|1[0-2])\b').firstMatch(s);if(iso!=null)return iso.group(0);final year=RegExp(r'\b(20\d\d)\b').firstMatch(s)?.group(1)??(has(s,['two thousand twenty six','दो हजार छब्बीस','दोन हजार सव्वीस'])?'2026':null);if(year==null)return null;for(var i=0;i<months.length;i++){if(months[i].any((m)=>s.split(' ').contains(m)))return '$year-${(i+1).toString().padLeft(2,'0')}';}return null;}
 String handle(String input){final s=normalize(input);reportRequested=false;if(s.isEmpty)return invalid();
 if(has(s,['speak marathi','मराठीत बोला','मराठी में','मराठी बोला'])||s=='मराठी'){lang=Lang.mr;return prompt;}
 if(has(s,['speak hindi','हिंदी में','हिन्दी में','हिंदी बोला'])||s=='हिंदी'){lang=Lang.hi;return prompt;}
 if(has(s,['speak english','english please','इंग्रजी बोला'])||s=='english'){lang=Lang.en;return prompt;}
 if(has(s,['start over','restart','फिर से शुरू','पुन्हा सुरू'])){audit=Audit();stage=Stage.category;return prompt;}
 if(has(s,['repeat','दोहराओ','पुन्हा सांगा']))return prompt;
 final nums=quantities(s);final correction=has(s,['correct','change','instead','सुधार','बदलो','दुरुस्त','नाही','नहीं','not ']);final receipt=has(s,['receipt','पावती','रसीद','पर्ची','recorded']);final received=has(s,['received','got','मिळाले','मिळालं','मिले','मिला','प्रत्यक्ष']);
 final pair=RegExp(r'(receipt|पावती|रसीद|पर्ची|recorded).+?(but|पण|लेकिन|मगर|परंतु)').hasMatch(s);
 if(!isResult&&pair&&received&&nums.length==2&&nums.every((n)=>n>=0&&n<=500)&&!correction){audit.recorded=nums[0];audit.received=nums[1];advance();return prompt;}
 if((stage==Stage.confirm||isResult)&&correction&&!yes(s)&&!(receipt&&received)){
 if(receipt||received){if(nums.length>1&&!has(s,['instead','नाही','नहीं','not ']))return ambiguous();if(nums.isNotEmpty&&(nums.last<0||nums.last>500))return invalid();if(receipt){audit.recorded=nums.isEmpty?null:nums.last;}else{audit.received=nums.isEmpty?null:nums.last;}advance();return prompt;}
 }
 switch(stage){
 case Stage.category:final aay=has(s,['aay','एएवाय','ए ए वाय','अंत्योदय','अन्त्योदय']);final phh=has(s,['phh','पीएचएच','पी एच एच','प्राधान्य','priority']);if(aay==phh)return t('Verified category required. Check your card or ration office.','कार्ड श्रेणी की जाँच करें।','कार्ड प्रकार तपासा.')+' '+prompt;audit.category=aay?'AAY':'PHH';if(aay)audit.members=null;break;
 case Stage.members:if(nums.length!=1)return nums.length>1?ambiguous():invalid();final n=nums.single;if(n<1||n>100||n!=n.roundToDouble())return invalid();audit.members=n.toInt();break;
 case Stage.month:final m=parseMonth(s);if(m==null)return invalid();audit.month=m;break;
 case Stage.recorded:case Stage.received:if(nums.length!=1)return nums.length>1?ambiguous():invalid();final n=nums.single;if(n<0||n>500)return invalid();if(stage==Stage.recorded){audit.recorded=n;}else{audit.received=n;}break;
 case Stage.fullMonth:if(!yes(s)&&!no(s))return invalid();if(yes(s)&&has(s,[' no',' नाही',' नहीं',' नही']))return invalid();audit.fullMonth=yes(s);break;
 case Stage.confirm:if(yes(s)){stage=Stage.result;return prompt;}if(no(s)){audit.recorded=null;audit.received=null;audit.fullMonth=null;advance();return prompt;}return invalid();
 case Stage.result:case Stage.report:if(has(s,['report','अहवाल','रिपोर्ट','statement'])){stage=Stage.report;reportRequested=true;return prompt;}return prompt;
 }
 advance();return prompt;
 }
}
