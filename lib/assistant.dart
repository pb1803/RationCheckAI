import 'engine.dart';

class Knowledge {
 final String id,source;
 final List<String> terms;
 final String en,hi,mr;
 const Knowledge(this.id,this.source,this.terms,this.en,this.hi,this.mr);
 String answer(Lang l)=>tr(l,en,hi,mr);
}
const knowledge=<Knowledge>[
 Knowledge('entitlement',ruleSource,['entitlement','how much','eligible','quantity','why','calculation','हक','हक्क','कितना','किती','का','क्यों','phh','aay','अंत्योदय'],
 'Under the NFSA base rule, PHH receives 5 kg of foodgrain per eligible person per month; AAY receives 35 kg per household per month. These are total foodgrain quantities, not separate rice and wheat entitlements.',
 'NFSA के मूल नियम में PHH के हर पात्र सदस्य को 5 किलो और अंत्योदय परिवार को कुल 35 किलो अनाज प्रति माह मिलता है। यह कुल अनाज है, अलग से चावल और गेहूं नहीं।',
 'NFSA च्या मूळ नियमानुसार PHH मधील प्रत्येक पात्र सदस्याला दरमहा 5 किलो व अंत्योदय कुटुंबाला एकूण 35 किलो धान्य मिळते. हे एकूण धान्य आहे.'),
 Knowledge('price',ruleSource,['price','free','charge','money','cost','paid','payment','पैसे','मुफ्त','मोफत','शुल्क','किंमत','रुपये'],
 'The cited Maharashtra NFSA page states that covered NFSA foodgrain is free from January 2024 through December 2028. Other goods or services may have different rules. Ask for a receipt if charged.',
 'महाराष्ट्र के NFSA पृष्ठ के अनुसार जनवरी 2024 से दिसंबर 2028 तक पात्र NFSA अनाज मुफ्त है। अन्य सामान के नियम अलग हो सकते हैं। पैसे मांगे जाएं तो रसीद मांगें।',
 'महाराष्ट्राच्या NFSA पृष्ठानुसार जानेवारी 2024 ते डिसेंबर 2028 पर्यंत पात्र NFSA धान्य मोफत आहे. इतर वस्तूंचे नियम वेगळे असू शकतात. पैसे घेतल्यास पावती मागा.'),
 Knowledge('portability','https://dfpd.gov.in/faqs/en',['migrant','migration','portability','another state','other state','onorc','travel','14445','दूसरे राज्य','दुसऱ्या राज्य','स्थलांतर','परप्रांत','राज्याबाहेर'],
 'One Nation One Ration Card allows eligible NFSA PHH/AAY beneficiaries to lift benefits using the existing card at participating locations. Check local availability and call 14445 for portability guidance.',
 'वन नेशन वन राशन कार्ड के तहत पात्र PHH/AAY लाभार्थी मौजूदा कार्ड से दूसरे भाग में राशन ले सकते हैं। मार्गदर्शन के लिए 14445 पर कॉल करें।',
 'वन नेशन वन रेशन कार्डमुळे पात्र PHH/AAY लाभार्थ्यांना सध्याच्या कार्डावर इतर ठिकाणी धान्य घेता येते. माहितीसाठी 14445 वर संपर्क करा.'),
 Knowledge('services','https://mahafood.gov.in/en/services/',['add name','remove name','address','update','change name','duplicate','lost','new card','apply','correction','नाव','नाम','पत्ता','पता','नया कार्ड','नवीन कार्ड','हरव','खो गया'],
 'Maharashtra RCMS supports new cards, duplicate copies, adding or removing members, name corrections and address changes. Open the official services page and follow the relevant application. An uploaded image cannot establish current eligibility.',
 'महाराष्ट्र RCMS में नया कार्ड, डुप्लीकेट, सदस्य जोड़ना या हटाना, नाम और पता बदलना उपलब्ध है। आधिकारिक सेवा पृष्ठ से आवेदन करें। फोटो से वर्तमान पात्रता सिद्ध नहीं होती।',
 'महाराष्ट्र RCMS वर नवीन कार्ड, प्रत, सदस्य जोडणे किंवा काढणे, नाव व पत्ता बदलणे या सेवा आहेत. अधिकृत सेवा पृष्ठावरून अर्ज करा. फोटोवरून सध्याची पात्रता सिद्ध होत नाही.'),
 Knowledge('card','https://mahafood.gov.in/en/ration-cards/',['card type','card category','colour','color','nph','apl','orange','white','yellow','scheme','श्रेणी','प्रकार','रंग','पिवळ','केशरी','सफेद'],
 'Maharashtra has AAY, PHH, NPH and state-scheme ration categories. Card colour alone does not establish NFSA entitlement. Check the printed category or the official RCMS record.',
 'महाराष्ट्र में AAY, PHH, NPH और राज्य योजना श्रेणियां हैं। कार्ड का रंग अकेले NFSA पात्रता नहीं बताता। छपी श्रेणी या RCMS रिकॉर्ड देखें।',
 'महाराष्ट्रात AAY, PHH, NPH आणि राज्य योजना प्रकार आहेत. केवळ कार्डाचा रंग NFSA पात्रता सिद्ध करत नाही. छापील प्रकार किंवा RCMS नोंद तपासा.'),
 Knowledge('grievance',grievanceSource,['complaint','complain','helpline','grievance','refused','denied','shopkeeper','fraud','shortfall','what should i do','शिकायत','तक्रार','दुकानदार','कमी','नकार','मदद','मदत'],
 'Keep your receipt and note the date, shop and actual quantity. Maharashtra lists 1800-22-4950 and 1967 for PDS help; 14445 for portability. You can use its official grievance portal. A reported mismatch is not proof of fraud.',
 'पावती रखें और तारीख, दुकान और वास्तविक मात्रा लिखें। महाराष्ट्र PDS सहायता: 1800-22-4950 या 1967। पोर्टेबिलिटी: 14445। सरकारी शिकायत पोर्टल का उपयोग करें। अंतर धोखाधड़ी का प्रमाण नहीं है।',
 'पावती जपा, तारीख, दुकान आणि प्रत्यक्ष मात्रा नोंदवा. महाराष्ट्र PDS मदत: 1800-22-4950 किंवा 1967. पोर्टेबिलिटी: 14445. अधिकृत तक्रार पोर्टल वापरा. फरक म्हणजे गैरव्यवहाराचा पुरावा नाही.'),
 Knowledge('partial',ruleSource,['partial','installment','instalment','split','later','remaining','next time','हप्ता','किस्त','उरले','बाकी','आंशिक'],
 'A partial collection cannot establish a full-month shortage. Compare like-for-like receipt and delivery first, then add all collections for the same month before assessing the monthly balance.',
 'आंशिक किस्त से पूरे महीने की कमी तय नहीं होती। पहले उसी रसीद और प्राप्त मात्रा की तुलना करें, फिर महीने की सभी किस्तें जोड़ें।',
 'अंशतः घेतलेल्या धान्यावरून महिन्याची तूट ठरत नाही. त्याच पावतीशी प्रत्यक्ष मात्रा तुलना करा आणि महिन्याच्या सर्व फेऱ्या जोडा.')
];
List<Knowledge> retrieve(String q,{String? previous}) {
 final n=normalize(q); final scored=<({Knowledge item,int score})>[];
 for(final k in knowledge){var score=0;for(final term in k.terms){if(n.contains(term))score+=term.contains(' ')?4:2;}if(score>0)scored.add((item:k,score:score));}
 scored.sort((a,b)=>b.score.compareTo(a.score));if(scored.isEmpty&&previous!=null&&RegExp(r'^(why|how|what about|and|क्यों|कसे|का|मग|और)').hasMatch(n)){return knowledge.where((k)=>k.id==previous).toList();}
 return scored.take(2).map((e)=>e.item).toList();
}
String? explicitCategory(String s){final n=normalize(s);final found=<String>{};if(RegExp(r'\b(aay|antyodaya)\b').hasMatch(n)||n.contains('अंत्योदय')||n.contains('अन्त्योदय')||n.contains('एएवाय'))found.add('AAY');if(RegExp(r'\bphh\b|\bpriority household').hasMatch(n)||n.contains('प्राधान्य')||n.contains('पीएचएच'))found.add('PHH');if(RegExp(r'\bnph\b|\bnon.priority|\bapl\b').hasMatch(n))found.add('OTHER');return found.length==1?found.single:null;}
class CardReading {
 final String text; final String? category; final int? members; final String? state;
 const CardReading(this.text,this.category,this.members,this.state);
}
CardReading readCard(String raw){
 final n=normalize(raw);final cat=explicitCategory(raw);
 final member=RegExp(r'(?:total members|family members|eligible members|number of members|कुल सदस्य|पात्र सदस्य|एकूण सदस्य|कुटुंबातील सदस्य)\s*[:\-]?\s*(\d{1,2})(?!\d)').firstMatch(n);
 final count=int.tryParse(member?.group(1)??'');
 final state=n.contains('maharashtra')||n.contains('महाराष्ट्र')?'Maharashtra':null;
 // OCR text may contain private data; never send it to a model or include it in a shared report.
 return CardReading(raw,cat,count!=null&&count>0?count:null,state);
}
String redact(String s)=>s.replaceAll(RegExp(r'(?:\d[ -]?){8,}'),'[redacted]').replaceAll(RegExp(r'[\w.+-]+@[\w.-]+\.\w+'),'[redacted]');
class Assistant {
 final Session session;
 Assistant(this.session);
 CardReading? card;
 List<Knowledge> sources=[];
 String? previous;
 Map<String,dynamic>? proposal;
 String mode='Local knowledge';
 String t(String e,String h,String m)=>session.t(e,h,m);
 void clear(){card=null;sources=[];previous=null;proposal=null;mode='Local knowledge';}
 String cardSummary(){final c=card;if(c==null)return t('No card loaded yet. Upload a photo, or tell me the printed category.','अभी कार्ड नहीं है। फोटो चुनें या श्रेणी बताएं।','कार्ड जोडलेले नाही. फोटो निवडा किंवा प्रकार सांगा.');
 final category=c.category??t('not clear','स्पष्ट नहीं','स्पष्ट नाही');
 final count=c.members?.toString()??t('not explicitly readable','स्पष्ट नहीं','स्पष्ट नाही');
 return t('I read category $category and member count $count. State: ${c.state??"not confirmed"}. These are OCR observations, not a government verification. Confirm the category and eligible count before I calculate.','कार्ड में श्रेणी $category और सदस्य संख्या $count पढ़ी। राज्य: ${c.state??"अपुष्ट"}। यह फोटो से पढ़ी जानकारी है, सरकारी सत्यापन नहीं। गणना से पहले पुष्टि करें।','कार्डावर प्रकार $category आणि सदस्य संख्या $count वाचली. राज्य: ${c.state??"अपुष्ट"}. ही फोटोवरून वाचलेली माहिती आहे, सरकारी पडताळणी नाही. गणनेपूर्वी पुष्टी करा.');}
 String acceptCard(String text){card=readCard(text);sources=[knowledge[4],knowledge[0]];previous='card';proposal=null;return cardSummary();}
 String? applyCard(){final c=card;if(c==null)return null;if(c.state!='Maharashtra')return t('I could not establish Maharashtra from the image. Tell me your state and printed category.','महाराष्ट्र स्पष्ट नहीं है। राज्य और श्रेणी बताएं।','महाराष्ट्र स्पष्ट नाही. राज्य व प्रकार सांगा.');
 if(c.category!='PHH'&&c.category!='AAY')return t('This category is not supported for NFSA calculation. Check the official record.','इस श्रेणी की गणना समर्थित नहीं है। सरकारी रिकॉर्ड देखें।','या प्रकाराची गणना समर्थित नाही. अधिकृत नोंद तपासा.');
 session.audit.category=c.category;session.audit.members=c.category=='PHH'?c.members:null;session.advance();return session.prompt;}
 Map<String,dynamic> context()=>{'category':session.audit.category,'eligible_members':session.audit.members,'month':session.audit.month,'receipt_kg':session.audit.recorded,'received_kg':session.audit.received,'full_month':session.audit.fullMonth,'stage':session.stage.name,'document_category':card?.category,'document_member_count':card?.members};
 String? local(String input){final n=normalize(input);session.reportRequested=false;mode='Local knowledge';sources=[];
 if(n.isEmpty)return session.invalid();
 if(session.has(n,['restart','start over','फिर से शुरू','पुन्हा सुरू'])){clear();return session.handle(input);}
 if(session.has(n,['use card','confirm card','use document','कार्ड वापरा','कार्ड सही','कार्ड की पुष्टि']))return applyCard()??cardSummary();
 if(session.has(n,['read card','card details','कार्ड की जानकारी','कार्डाची माहिती'])||n=='my card'){sources=[knowledge[4]];return cardSummary();}
 if(proposal!=null&&(session.yes(n)||session.no(n))){final p=proposal!;proposal=null;if(session.no(n))return t('Discarded the suggestion. Tell me what to change.','सुझाव हटा दिया। क्या बदलना है?','सूचना रद्द केली. काय बदलायचे ते सांगा.');
 final a=session.audit;final cat=p['category'];if(cat=='PHH'||cat=='AAY'){a.category=cat;if(cat=='AAY')a.members=null;}if(p['members'] is int&&a.category!='AAY')a.members=p['members'] as int;if(p['month'] is String)a.month=p['month'] as String;if(p['recorded'] is num)a.recorded=(p['recorded'] as num).toDouble();if(p['received'] is num)a.received=(p['received'] as num).toDouble();if(p['full_month'] is bool)a.fullMonth=p['full_month'] as bool;session.advance();return session.prompt;}
 if(proposal!=null)proposal=null;
 final question=input.contains('?')||RegExp(r'\b(how|why|what|where|can i|tell me|explain|is it|does it)\b').hasMatch(n)||session.has(n,['कितना','किती','क्यों','कसे','कुठे','क्या','काय','कैसे','मग','समझा','सांगा']);
 final matches=retrieve(n,previous:question?previous:null);
 if(matches.isNotEmpty&&(question||matches.first.id=='grievance'||matches.first.id=='price'||matches.first.id=='portability'||matches.first.id=='services'||(matches.first.id=='partial'&&!session.has(n,['partial collection','one installment','one instalment','एक किस्त','एक फेरी'])))){
 sources=matches;previous=matches.first.id;final contextual=session.audit.entitlement;
 final detail=matches.any((k)=>k.id=='entitlement')&&contextual!=null?t(' With your currently stated category and member count, the base entitlement is ${kg(contextual)} kg per month.',' आपके बताए विवरण से मूल हक ${kg(contextual)} किलो प्रति माह है।',' तुम्ही सांगितलेल्या माहितीनुसार मूळ हक्क दरमहा ${kg(contextual)} किलो आहे.'):'';return matches.map((k)=>k.answer(session.lang)).join(' ')+detail;
 }
 // Extract labeled facts independently of order. Do not use arbitrary numbers as eligible members.
 if(!question){final a=session.audit;final cat=explicitCategory(n);
 final member=RegExp(r'(?:eligible members|family members|members|people|सदस्य|माणसे|माणसं|लोग)\s*(?:are|is|हैं|आहेत)?\s*[:=]?\s*(\d{1,2})(?!\d)').firstMatch(n);
 final before=RegExp(r'(\d{1,2})\s*(?:eligible members|family members|members|people|सदस्य|माणसे|माणसं|लोग)').firstMatch(n);
 final count=int.tryParse(member?.group(1)??before?.group(1)??'');
 final month=session.parseMonth(n);
 var changed=false;final catPresent=cat=='PHH'||cat=='AAY';
 if(catPresent&&!session.has(n,['not phh','not aay','phh or aay','aay or phh'])){a.category=cat;if(cat=='AAY')a.members=null;changed=true;}
 if(count!=null&&count>0&&a.category!='AAY'){a.members=count;changed=true;}
 if(month!=null){a.month=month;changed=true;}
 if(session.has(n,['whole month','full month','पूरे महीने','पूर्ण महिना','संपूर्ण महिना'])&&!session.has(n,['not','partial','नहीं','नाही'])){a.fullMonth=true;changed=true;}
 if(session.has(n,['partial collection','one installment','one instalment','एक किस्त','एक फेरी'])){a.fullMonth=false;changed=true;}
 final receipt=RegExp(r'\b(receipt|recorded)\b').hasMatch(n)||session.has(n,['पावती','रसीद','पर्ची']);
 final received=RegExp(r'\b(received|got|delivered)\b').hasMatch(n)||session.has(n,['मिळाले','मिळालं','मिले','मिला','प्रत्यक्ष']);
 final values=quantities(n).where((v)=>v>=0&&v<=500).toList();
 if(receipt!=received&&values.length==1){if(receipt){a.recorded=values.single;}else{a.received=values.single;}changed=true;}
 if(changed){
 final pair=RegExp(r'(receipt|पावती|रसीद|recorded).*?(but|पण|लेकिन|मगर|परंतु)').firstMatch(n);
 if(pair!=null){final left=n.substring(pair.start,pair.end);final right=n.substring(pair.end);final x=quantities(left).where((v)=>v>=0&&v<=500).toList();final y=quantities(right).where((v)=>v>=0&&v<=500).toList();if(x.length==1&&y.length==1){a.recorded=x.single;a.received=y.single;}}
 session.advance();return session.prompt;}
 }
 if(question){return null;}
 final oldStage=session.stage;final result=session.handle(input);
 if(session.stage!=oldStage||session.reportRequested||result==session.ambiguous())return result;
 if(session.isResult&&!session.has(n,['repeat','दोहराओ','पुन्हा सांगा']))return null;
 if(result!=session.invalid()&&!result.endsWith(session.invalid()))return result;
 return null;
 }
 String fallback()=>t('I could not resolve that confidently. Ask about entitlement, card services, portability, prices, complaints, or tell me the missing detail.','मैं इसे भरोसे से नहीं समझ पाया। हक, कार्ड सेवा, पोर्टेबिलिटी, कीमत, शिकायत या बाकी जानकारी के बारे में बताएं।','हे खात्रीने समजले नाही. हक्क, कार्ड सेवा, पोर्टेबिलिटी, किंमत, तक्रार किंवा उरलेली माहिती सांगा.')+' '+session.prompt;
 String model(Map<String,dynamic> data){mode='Local model + retrieved sources';sources=knowledge.where((k)=>(data['sources'] as List? ?? []).contains(k.id)).toList();final raw=data['proposal'];final valid=<String,dynamic>{};if(raw is Map){for(final k in ['category','members','month','recorded','received','full_month']){final v=raw[k];if(k=='category'&&(v=='PHH'||v=='AAY'))valid[k]=v;if(k=='members'&&v is int&&v>0&&v<=100)valid[k]=v;if(k=='month'&&v is String&&RegExp(r'^20\d\d-(0[1-9]|1[0-2])$').hasMatch(v))valid[k]=v;if((k=='recorded'||k=='received')&&v is num&&v.isFinite&&v>=0&&v<=500)valid[k]=v;if(k=='full_month'&&v is bool)valid[k]=v;}}
 final reply=data['reply'] is String?(data['reply'] as String).trim():'';if(valid.isNotEmpty){proposal=valid;return '$reply\n'+t('Proposed details:','प्रस्तावित विवरण:','सुचवलेली माहिती:')+' '+valid.entries.map((x)=>'${x.key}: ${x.value}').join(', ')+'. '+t('Say yes to use these, or no to discard.','इन्हें स्वीकार करने के लिए हाँ या नहीं कहें।','स्वीकारण्यासाठी हो किंवा नाकारण्यासाठी नाही म्हणा.');}return reply.isNotEmpty?reply:fallback();}
}
