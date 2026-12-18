import SwiftUI

/**
 we need to configure our data store first
 then onboard user if necessary
 continue along to show landing screen -> map
 */

@main struct Explorer: App {
    @State private var jsonHandler = JSONHandling()
    
    var body: some Scene {
        WindowGroup {
            ContentView(jsonHandler: jsonHandler)
        }
    }
}
