import sys, os, json
sys.path.insert(0, os.path.dirname(__file__))
from common import *

PRIORITY = [
 "Applications/Alarms.app", "Applications/Alarms.app/PlugIns/AlarmWidget.appex",
 "Applications/CalendarPebble.app", "Applications/CalendarPebble.app/Extensions/CalendarPosterExtension.appex",
 "Applications/CalendarPebbleNonPersonal.app/PlugIns/CalendarWidgetExtension.appex",
 "Applications/Cerberus.app", "Applications/Check In.app", "Applications/ClimateProxy.app/PlugIns/WeatherWidget.appex",
 "Applications/CupBoard.app", "Applications/FaceTime.app", "Applications/FindMy.app",
 "Applications/Home.app", "Applications/Home.app/Extrafakes",
 "Applications/Home.app/Extensions/CameraFace.appex", "Applications/Home.app/Extensions/HomeFace.appex",
 "Applications/Home.app/PlugIns/HomeWidgetTV.appex", "Applications/Intercom.app", "Applications/MediaRemoteUI.app",
 "Applications/Messages.app", "Applications/MobileSafari.app", "Applications/Music.app", "Applications/Music.app/LyricsX_LyricsX.bundle",
 "Applications/MusicNonPersonal.app/PlugIns/MusicWidgets.appex", "Applications/NowCooking.app",
 "Applications/PebbleSettingsApp.app", "Applications/PosterBoard.app",
 "Applications/PodcastsPebble.app", "Applications/PodcastsPebbleNonPersonal.app/PlugIns/PebblePodcastsWidgetExtension.appex",
 "Applications/PumpkinSiriSystemUI.app", "Applications/Reminders.app", "Applications/Setup.app",
 "Applications/Siri.app", "Applications/Siri AI.app", "Applications/SoundScapesApp.app",
 "Applications/SoundScapesApp.app/PlugIns/SoundScapesWidget.appex", "Applications/SpeakerGroupSetup.app",
 "Applications/SymbolProxy.app/PlugIns/StocksWidget.appex", "Applications/Timers.app", "Applications/Timers.app/Frameworks/TimerAppIntents.framework",
 "Applications/TVMirror.app", "Applications/TVUserProfileService.app", "Applications/TVSystemHomeUIService.app", "Applications/TVDiagnostics.app",
 "Applications/Weather.app", "Applications/Weather.app/PlugIns/WeatherFace.appex",
 "Applications/World Clock.app", "Applications/World Clock.app/PlugIns/WorldClockWidget.appex",
 "System/Library/CoreServices/BreadBoard.app",
 "System/Library/ExtensionKit/Extensions/WidgetFaceExtension.appex",
 "System/Library/ExtensionKit/Extensions/PhotosClockPoster.appex",
 "System/Library/ExtensionKit/Extensions/PhotosPosterProvider.appex",
 "System/Library/ExtensionKit/Extensions/PhotosMemoriesPoster.appex",
 "System/Library/ExtensionKit/Extensions/BreadBoardIntentsExtension.appex",
 "System/Library/ExtensionKit/Extensions/AvatarPosterExtension.appex",
 "System/Library/PrivateFrameworks/ClockFacePosters.framework/PlugIns/DimensionalAnalogPosterExtension.appex",
 "System/Library/PrivateFrameworks/ClockFacePosters.framework/PlugIns/ResponsiveArtPosterExtension.appex",
 "System/Library/PrivateFrameworks/ClockFacePosters.framework/PlugIns/SimpleClockPosterExtension.appex",
 "System/Library/PrivateFrameworks/ClockFacePosters.framework/PlugIns/SimpleDigitalPosterExtension.appex",
 "System/Library/Frameworks/ContactsUI.framework/PlugIns/MonogramPosterExtension.appex",
 "System/Library/PrivateFrameworks/WatchFacesWallpaperSupport.framework/PlugIns/SnoopyPoster.appex",
 "System/Library/PrivateFrameworks/Charcuterie.framework", "System/Library/PrivateFrameworks/ClockFacePostersUI.framework",
 "System/Library/PrivateFrameworks/SimpleClockFacePosters.framework", "System/Library/PrivateFrameworks/CalendarPoster.framework",
 "System/Library/PrivateFrameworks/CalendarWidget.framework", "System/Library/PrivateFrameworks/PosterBoard.framework",
 "System/Library/PrivateFrameworks/PosterKit.framework", "System/Library/PrivateFrameworks/PosterUIFoundation.framework",
 "System/Library/PrivateFrameworks/RushmoreFramework.framework", "System/Library/PrivateFrameworks/PebbleNowPlaying.framework",
 "System/Library/PrivateFrameworks/PebblePlayUIFramework.framework", "System/Library/PrivateFrameworks/PebbleSettings.framework",
 "System/Library/PrivateFrameworks/PebbleSettingsKit.framework", "System/Library/PrivateFrameworks/PebbleUI.framework",
 "System/Library/PrivateFrameworks/PhotosPosterUI.framework", "System/Library/PrivateFrameworks/PhotosUICore.framework",
 "System/Library/PrivateFrameworks/ProximityControl.framework", "System/Library/PrivateFrameworks/Proximity.framework",
 "System/Library/PrivateFrameworks/Home.framework", "System/Library/PrivateFrameworks/HomeUI2.framework",
 "System/Library/PrivateFrameworks/SiriSetup.framework", "System/Library/PrivateFrameworks/SiriUI.framework",
 "System/Library/PrivateFrameworks/SiriUICore.framework", "System/Library/PrivateFrameworks/SpringBoardHome.framework",
 "System/Library/PrivateFrameworks/SonicKit.framework", "System/Library/PrivateFrameworks/ContinuitySing.framework",
 "System/Library/PrivateFrameworks/WidgetKit.framework", "System/Library/PrivateFrameworks/MediaRemote.framework",
 "System/Library/PrivateFrameworks/MobileTimer.framework", "System/Library/PrivateFrameworks/TVSystemUI.framework",
 "System/Library/PrivateFrameworks/TVSystemPanelUI.framework", "System/Library/PrivateFrameworks/TVOSUpdateUI.framework",
 "System/Library/PrivateFrameworks/WeatherUI.framework", "System/Library/PrivateFrameworks/Weather.framework",
 "System/Library/PrivateFrameworks/WeatherAppSupport.framework", "System/Library/PrivateFrameworks/WeatherCore.framework",
 "System/Library/PrivateFrameworks/Stocks.framework", "System/Library/PrivateFrameworks/StocksCore.framework",
 "System/Library/PreferenceBundles/PebbleSettingsAccessibility.bundle", "System/Library/PreferenceBundles/PebbleSettingsHomeKitFeatures.bundle",
 "System/Library/PreferenceBundles/TVPhotosSettings.bundle",
 "System/Library/Frameworks/ContactsUI.framework",
 "System/Library/PrivateFrameworks/HomePodSensoryKit.framework", "System/Library/PrivateFrameworks/BreadBoardFramework.framework",
 "System/Library/PrivateFrameworks/HomeDataModel.framework", "System/Library/PrivateFrameworks/HomeAppIntents.framework",
 "System/Library/PrivateFrameworks/HomeKitDaemon.framework", "System/Library/PrivateFrameworks/HomeKitClips.framework",
 "System/Library/UserNotifications/Bundles/com.apple.Home.bundle",
 "System/Library/AccessibilityBundles/BreadBoard.axbundle", "System/Library/AccessibilityBundles/Home Module.axbundle",
 "System/Library/AccessibilityBundles/Setup.axbundle",
]

bs = find_en_bundles()
avail = set(bs)
summary = {}
total_keys = 0
existing = json.load(open('/Users/arseny/Projects/stuff/HomeViewOS17/RE/data/localization.json'))

def safe_name(rel):
    return rel.replace('/', '__')

for rel in PRIORITY:
    if rel not in avail:
        # allow prefix match e.g. Home.app/Extensions
        print("MISSING", rel)
        continue
    merged = {}
    for fn in bs[rel]:
        if not fn.endswith('.strings'): continue
        p = os.path.join(HV, rel, 'en.lproj', fn)
        d = parse_strings_file(p)
        if len(bs[rel]) == 1 or fn in ('Localizable.strings','Localized.strings','HomeWidgetTV.strings'):
            merged.update(d)
        else:
            for k,v in d.items():
                merged[f'{fn}:{k}'] = v
    out = os.path.join(OUT, 'strings', safe_name(rel) + '.txt')
    with open(out, 'w') as f:
        f.write(f"# Bundle: {rel}\n# Files: {', '.join(bs[rel])}\n# Keys: {len(merged)}\n")
        for k in sorted(merged):
            v = merged[k]
            if isinstance(v, str):
                f.write(f"{k} = {v}\n")
            else:
                f.write(f"{k} = {json.dumps(v, ensure_ascii=False)}\n")
    summary[rel] = {'files': bs[rel], 'keys': len(merged), 'out': os.path.relpath(out, OUT)}
    total_keys += len(merged)
    print(f"{rel}: {len(merged)} keys")
json.dump(summary, open(os.path.join(OUT,'data','strings_summary.json'),'w'), indent=1, sort_keys=True)
print("TOTAL bundles", len(summary), "keys", total_keys)
