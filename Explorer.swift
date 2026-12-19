/**
 we need to configure our data store first
 then onboard user if necessary
 continue along to show landing screen -> map
 */

import SwiftUI

@main struct Explorer: App {
    @State private var writeError: Bool
    @State private var optionsExist: Bool

    init() {
        writeError = false
        optionsExist = false
    }
    var body: some Scene {
        WindowGroup {
            ContentView(jsonHandler: JSONHandling(optionsExist: $optionsExist, writeError: $writeError))
        }
    }
}
