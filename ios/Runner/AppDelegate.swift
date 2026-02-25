import UIKit
import Flutter
import Firebase

@main
@objc class AppDelegate: FlutterAppDelegate {
    var flutterChannel: FlutterMethodChannel?
    var blurEffectView: UIView?
    
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
//     self.window.makeSecure()
      
    FirebaseApp.configure()
      setUpBlurEffectView()
    
    // FirebaseAppDelegateProxyEnabled를 비활성화합니다. 구글독스 시
    Messaging.messaging().isAutoInitEnabled = false
    GeneratedPluginRegistrant.register(with: self)
      // Flutter MethodChannel 설정
             let controller: FlutterViewController = window?.rootViewController as! FlutterViewController
             flutterChannel = FlutterMethodChannel(name: "co.kr.plandarowner.app/capture", binaryMessenger: controller.binaryMessenger)

             // 화면 캡처 감지 옵저버 설정
             NotificationCenter.default.addObserver(self, selector: #selector(userDidTakeScreenshot), name: UIApplication.userDidTakeScreenshotNotification, object: nil)
      window?.makeSecure()

             return super.application(application, didFinishLaunchingWithOptions: launchOptions)

  }
    func setUpBlurEffectView() {
        let blurEffect = UIBlurEffect(style: .regular)
        blurEffectView = UIVisualEffectView(effect: blurEffect)
        blurEffectView?.frame = window?.bounds ?? UIScreen.main.bounds
        blurEffectView?.isHidden = true
        window?.addSubview(blurEffectView!)
    }
    
    @objc func userDidTakeScreenshot() {
            // Flutter로 이벤트 전달
        let isCaptured = UIScreen.main.isCaptured
            blurEffectView?.isHidden = !isCaptured
            flutterChannel?.invokeMethod("onScreenshot", arguments: nil)
        }
    
    override func application(_ application: UIApplication, didReceiveRemoteNotification userInfo: [AnyHashable: Any], fetchCompletionHandler completionHandler: @escaping (UIBackgroundFetchResult) -> Void) {
        // Handle your own remote notification handling here.
        // 본인의 원격 알림 처리 로직을 여기에 추가하세요.
      }
}

//@objc extension FWFUIDelegate {
//  @objc
//  func webView(_ webView: WKWebView,
//               runJavaScriptAlertPanelWithMessage message: String,
//               initiatedByFrame frame: WKFrameInfo,
//               completionHandler: @escaping () -> Void) {
//    let alert = UIAlertController(title: nil, message: message, preferredStyle: .alert)
//    alert.addAction(UIAlertAction(title: "확인", style: .default) { _ in
//      completionHandler()
//    })
//    // find top‑most view controller to present on
//    UIApplication.shared.keyWindow?.rootViewController?.present(alert, animated: true)
//  }
//
//  @objc
//  func webView(_ webView: WKWebView,
//               runJavaScriptConfirmPanelWithMessage message: String,
//               initiatedByFrame frame: WKFrameInfo,
//               completionHandler: @escaping (Bool) -> Void) {
//    let alert = UIAlertController(title: nil, message: message, preferredStyle: .alert)
//    alert.addAction(UIAlertAction(title: "확인", style: .default) { _ in completionHandler(true) })
//    alert.addAction(UIAlertAction(title: "취소", style: .cancel) { _ in completionHandler(false) })
//    UIApplication.shared.keyWindow?.rootViewController?.present(alert, animated: true)
//  }
//}




extension UIWindow {
    func makeSecure() {
        let field = UITextField()
        let view = UIView(frame: CGRect(x: 0, y: 0, width: field.frame.self.width, height: field.frame.self.height))
        field.isSecureTextEntry = true
        self.addSubview(field)
        self.layer.superlayer?.addSublayer(field.layer)
        field.layer.sublayers?.last!.addSublayer(self.layer)
        field.leftView = view
        field.leftViewMode = .always
    }
}
