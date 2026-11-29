import re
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
            s=gradle.read_text().replace('minSdk = flutter.minSdkVersion','minSdk = 24').replace('minSdkVersion flutter.minSdkVersion','minSdkVersion 24').replace('compileSdk = flutter.compileSdkVersion','compileSdk = 36').replace('compileSdkVersion flutter.compileSdkVersion','compileSdkVersion 36').replace('ndkVersion = flutter.ndkVersion','ndkVersion = "27.0.12077973"').replace('ndkVersion flutter.ndkVersion','ndkVersion "27.0.12077973"');s += '\n\ndependencies {\n    implementation("com.google.mlkit:text-recognition-devanagari:16.0.0")\n}\n' if 'text-recognition-devanagari' not in s else '';gradle.write_text(s)
p=root/'ios/Runner/Info.plist'
if p.exists():
    with p.open('rb') as f: data=plistlib.load(f)
    data.update(CFBundleDisplayName='RationCheck AI',NSMicrophoneUsageDescription='Speak to verify your ration.',NSSpeechRecognitionUsageDescription='Convert spoken ration details into a verification conversation.')
    data['NSPhotoLibraryUsageDescription']='Choose a ration card image for local text recognition.'
    with p.open('wb') as f: plistlib.dump(data,f,sort_keys=False)
    project=root/'ios/Runner.xcodeproj/project.pbxproj'
    if project.exists():
        s=re.sub(r'IPHONEOS_DEPLOYMENT_TARGET = [\d.]+;', 'IPHONEOS_DEPLOYMENT_TARGET = 15.5;', project.read_text());project.write_text(s)
    pod=root/'ios/Podfile'
    if pod.exists():
        s=pod.read_text();s=re.sub(r"^\s*#?\s*platform :ios,.*$", "platform :ios, '15.5'", s, flags=re.M)
        if "platform :ios" not in s:s="platform :ios, '15.5'\n"+s
        s=s.replace("target 'Runner' do", "target 'Runner' do\n  pod 'GoogleMLKit/TextRecognitionDevanagari', '~> 7.0.0'")
        s=s.replace('flutter_additional_ios_build_settings(target)', "flutter_additional_ios_build_settings(target)\n    target.build_configurations.each do |config|\n      config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '15.5'\n      config.build_settings['EXCLUDED_ARCHS[sdk=*]'] = 'armv7'\n    end")
        pod.write_text(s)
p=root/'web/index.html'
if p.exists():
    s=p.read_text().replace('<title>rationcheck_ai</title>','<title>RationCheck AI</title>').replace('content="rationcheck_ai"','content="RationCheck AI"');p.write_text(s)
