/**
 we need to configure our data store first
 then onboard user if necessary
 continue along to show landing screen -> map
 */

import SwiftUI

@main struct Explorer: App {
    @State private var writeError: Bool
    @State private var noOptionsExist: Bool

    init() {
        writeError = false
        noOptionsExist = true
    }
    var body: some Scene {
        WindowGroup {
            ContentView(
                jsonHandler: JSONHandling(noOptionsExist: $noOptionsExist, writeError: $writeError))
        }
    }
}
