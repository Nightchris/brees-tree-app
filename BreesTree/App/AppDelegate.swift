import UIKit
import FirebaseCore
import FirebaseMessaging

/// AppDelegate for Firebase initialization and push notification setup
class AppDelegate: NSObject, UIApplicationDelegate {
    
    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil
    ) -> Bool {
        FirebaseApp.configure()
        
        HealthKitManager.shared.enableBackgroundDelivery()
        
        Task {
            _ = try? await NotificationManager.shared.requestAuthorization()
        }
        
        print("[App] Bree's Tree launched")
        return true
    }
    
    func application(
        _ application: UIApplication,
        didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data
    ) {
        Messaging.messaging().apnsToken = deviceToken
        print("[App] Registered for remote notifications")
    }
}
