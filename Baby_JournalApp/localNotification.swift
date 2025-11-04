//
//  localNotification.swift
//  Baby_JournalApp
//
//  Created by Silstone on 25/08/21.
//

import Foundation
import UserNotifications

final class NotificationControl {

        static let shared = NotificationControl()

        private let notificationCenter = UNUserNotificationCenter.current()

        func requestAuthorization() {
            notificationCenter.requestAuthorization(options: [.alert, .badge, .sound, .criticalAlert, .provisional]) { (granted, error) in

                guard granted else { return }
                print(granted)
                self.getNotificationSettings()

            }
        }

        func getNotificationSettings() {
            notificationCenter.getNotificationSettings { (settings) in
                print(settings)
            }
        }

        func scheduleNotification(notificationType:String) {

            print("local notification-",notificationType)
            
            let content = UNMutableNotificationContent()
            content.title = notificationType
            content.body = "See the Baby growth information"
            content.sound = UNNotificationSound.defaultCritical
            content.badge = 1
            content.categoryIdentifier = "babyGrowth"

            let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 3, repeats: false)
            let identifier = "Local Notification"

            let request = UNNotificationRequest(identifier: identifier, content: content, trigger: trigger)

            notificationCenter.add(request) { (error) in
                guard let error = error else { return }
                print(error.localizedDescription)
            }
        }
    }
