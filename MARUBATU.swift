import SwiftUI

@main
struct MARUBATUApp: App {
    init() {
        AppFont.register()
        _ = PurchaseManager.shared
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
