import UIKit
import MobileCoreServices
import UniformTypeIdentifiers

class ContentBlockerRequestHandler: NSObject, NSExtensionRequestHandling {
    func beginRequest(with context: NSExtensionContext) {
        let blockerListURL = Bundle.main.url(forResource: "blockerList", withExtension: "json")!
        let attachment = NSItemProvider(contentsOf: blockerListURL)!
        let item = NSExtensionItem()
        item.attachments = [attachment]
        context.completeRequest(returningItems: [item], completionHandler: nil)
    }
}
