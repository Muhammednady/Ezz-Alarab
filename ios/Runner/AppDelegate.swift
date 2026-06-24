import UIKit
import Flutter
import GoogleMaps

@main
@objc class AppDelegate: FlutterAppDelegate {

    private let CHANNEL = "app.links/channel"
    private var initialLink: String? = nil
    private var methodChannel: FlutterMethodChannel?

    override func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil
    ) -> Bool {

        // ✅ REGISTER FLUTTER PLUGINS (CRITICAL)
        GeneratedPluginRegistrant.register(with: self)

        // Google Maps
        GMSServices.provideAPIKey("AIzaSyBGrxlxe_WkPXC_2CGhIZcyEcj7yMvwhB8")

        // Cold start – URL scheme
        if let url = launchOptions?[.url] as? URL {
            initialLink = url.absoluteString
        }

        // Cold start – universal link
        if let activityDict = launchOptions?[.userActivityDictionary] as? [AnyHashable: Any],
           let userActivity = activityDict["UIApplicationLaunchOptionsUserActivityKey"] as? NSUserActivity,
           userActivity.activityType == NSUserActivityTypeBrowsingWeb,
           let url = userActivity.webpageURL {
            initialLink = url.absoluteString
        }

        let result = super.application(application, didFinishLaunchingWithOptions: launchOptions)

        // Create MethodChannel AFTER Flutter is ready
        if let flutterVC = window?.rootViewController as? FlutterViewController {
            methodChannel = FlutterMethodChannel(
                name: CHANNEL,
                binaryMessenger: flutterVC.binaryMessenger
            )

            methodChannel?.setMethodCallHandler { [weak self] call, result in
                guard let self = self else { return }

                if call.method == "getInitialLink" {
                    result(self.initialLink)
                } else {
                    result(FlutterMethodNotImplemented)
                }
            }
        }

        return result
    }

    override func application(
        _ app: UIApplication,
        open url: URL,
        options: [UIApplication.OpenURLOptionsKey: Any] = [:]
    ) -> Bool {
        sendLinkToFlutter(url.absoluteString)
        return true
    }

    override func application(
        _ application: UIApplication,
        continue userActivity: NSUserActivity,
        restorationHandler: @escaping ([UIUserActivityRestoring]?) -> Void
    ) -> Bool {

        if userActivity.activityType == NSUserActivityTypeBrowsingWeb,
           let url = userActivity.webpageURL {

            sendLinkToFlutter(url.absoluteString)
            return true
        }

        return false
    }

    private func sendLinkToFlutter(_ link: String) {
        methodChannel?.invokeMethod("onLinkReceived", arguments: link)
    }
}
