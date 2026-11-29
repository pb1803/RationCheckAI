import pathlib, plistlib, xml.etree.ElementTree as ET
root=pathlib.Path(__file__).resolve().parent.parent
ns='http://schemas.android.com/apk/res/android'; ET.register_namespace('android',ns)
a=lambda k:f'{{{ns}}}{k}'
p=root/'android/app/src/main/AndroidManifest.xml'
if p.exists():
    tree=ET.parse(p); manifest=tree.getroot()
    for permission in ('android.permission.RECORD_AUDIO','android.permission.INTERNET'):
        if not any(e.get(a('name'))==permission for e in manifest.findall('uses-permission')):
            manifest.insert(0,ET.Element('uses-permission',{a('name'):permission}))
    queries=manifest.find('queries')
    if queries is None: queries=ET.SubElement(manifest,'queries')
    for action in ('android.speech.RecognitionService','android.intent.action.TTS_SERVICE'):
        if not any(e.get(a('name'))==action for e in queries.findall('intent/action')):
            intent=ET.SubElement(queries,'intent');ET.SubElement(intent,'action',{a('name'):action})
    manifest.find('application').set(a('label'),'RationCheck AI')
    ET.indent(tree,space='    ');tree.write(p,encoding='utf-8',xml_declaration=True)
    for gradle in [root/'android/app/build.gradle.kts',root/'android/app/build.gradle']:
        if gradle.exists():
            s=gradle.read_text().replace('minSdk = flutter.minSdkVersion','minSdk = 24').replace('minSdkVersion flutter.minSdkVersion','minSdkVersion 24').replace('compileSdk = flutter.compileSdkVersion','compileSdk = 36').replace('compileSdkVersion flutter.compileSdkVersion','compileSdkVersion 36').replace('ndkVersion = flutter.ndkVersion','ndkVersion = "27.0.12077973"').replace('ndkVersion flutter.ndkVersion','ndkVersion "27.0.12077973"');gradle.write_text(s)
p=root/'ios/Runner/Info.plist'
if p.exists():
    with p.open('rb') as f: data=plistlib.load(f)
    data.update(CFBundleDisplayName='RationCheck AI',NSMicrophoneUsageDescription='Speak to verify your ration.',NSSpeechRecognitionUsageDescription='Convert spoken ration details into a verification conversation.')
    with p.open('wb') as f: plistlib.dump(data,f,sort_keys=False)
p=root/'web/index.html'
if p.exists():
    s=p.read_text().replace('<title>rationcheck_ai</title>','<title>RationCheck AI</title>').replace('content="rationcheck_ai"','content="RationCheck AI"');p.write_text(s)
