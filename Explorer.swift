import SwiftUI

/**
 we need to configure our data store first
 then onboard user if necessary
 continue along to show landing screen -> map
 */

@main struct Explorer: App {
    @ObservedObject private var jsonHandler = JSONHandling()
    
    // Create or load an inital JSON
    init() {
        jsonHandler.checkOptionsExist()
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView(jsonHandler: jsonHandler)
        }
    }
}
