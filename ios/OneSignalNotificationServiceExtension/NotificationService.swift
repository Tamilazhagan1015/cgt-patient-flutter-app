//
//  NotificationService.swift
//  OneSignalNotificationServiceExtension
//
//  Created by TYSON VIGNESH on 19/08/25.
//

import UserNotifications

class NotificationService: UNNotificationServiceExtension {
    
    var contentHandler: ((UNNotificationContent) -> Void)?
    var bestAttemptContent: UNMutableNotificationContent?
    
    override func didReceive(
        _ request: UNNotificationRequest,
        withContentHandler contentHandler: @escaping (UNNotificationContent) -> Void
    ) {
        self.contentHandler = contentHandler
        bestAttemptContent = (request.content.mutableCopy() as? UNMutableNotificationContent)
        
        guard let bestAttemptContent = bestAttemptContent else {
            return
        }
        
        // 🔹 Example: Modify the notification title
        bestAttemptContent.title = "\(bestAttemptContent.title) [modified]"
        
        // 🔹 Example: Download and attach an image if available
        if let imageURLString = request.content.userInfo["image-url"] as? String,
           let imageURL = URL(string: imageURLString) {
            
            let task = URLSession.shared.downloadTask(with: imageURL) { location, _, _ in
                if let location = location {
                    let tmpURL = URL(fileURLWithPath: location.path + ".jpg")
                    try? FileManager.default.moveItem(at: location, to: tmpURL)
                    
                    if let attachment = try? UNNotificationAttachment(identifier: "image", url: tmpURL, options: nil) {
                        bestAttemptContent.attachments = [attachment]
                    }
                }
                contentHandler(bestAttemptContent)
            }
            task.resume()
        } else {
            // No image, just deliver modified content
            contentHandler(bestAttemptContent)
        }
    }
    
    override func serviceExtensionTimeWillExpire() {
        // Called just before the extension is about to be terminated
        if let contentHandler = contentHandler, let bestAttemptContent = bestAttemptContent {
            contentHandler(bestAttemptContent)
        }
    }
}

//import UserNotifications
//import OneSignalExtension
//
//class NotificationService: UNNotificationServiceExtension {
//    var contentHandler: ((UNNotificationContent) -> Void)?
//    var receivedRequest: UNNotificationRequest!
//    var bestAttemptContent: UNMutableNotificationContent?
//
//    // Note this extension only runs when `mutable_content` is set
//    // Setting an attachment or action buttons automatically sets the property to true
//    override func didReceive(_ request: UNNotificationRequest, withContentHandler contentHandler: @escaping (UNNotificationContent) -> Void) {
//        self.receivedRequest = request
//        self.contentHandler = contentHandler
//        self.bestAttemptContent = (request.content.mutableCopy() as? UNMutableNotificationContent)
//
//        if let bestAttemptContent = bestAttemptContent {
//            // DEBUGGING: Uncomment the 2 lines below to check this extension is executing
////            print("Running NotificationServiceExtension")
////            bestAttemptContent.body = "[Modified] " + bestAttemptContent.body
//
//            OneSignalExtension.didReceiveNotificationExtensionRequest(self.receivedRequest, with: bestAttemptContent, withContentHandler: self.contentHandler)
//        }
//    }
//
//    override func serviceExtensionTimeWillExpire() {
//        // Use this as an opportunity to deliver your "best attempt" at modified content, otherwise the original push payload will be used.
//        if let contentHandler = contentHandler, let bestAttemptContent =  bestAttemptContent {
//            OneSignalExtension.serviceExtensionTimeWillExpireRequest(self.receivedRequest, with: self.bestAttemptContent)
//            contentHandler(bestAttemptContent)
//        }
//    }
//}
