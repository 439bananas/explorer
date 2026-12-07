import SwiftUI
import Playgrounds

struct ContentView: View {
    var body: some View {
        TabView {
            Tab("Map", systemImage: "map") {
                Text("A")
            }
            Tab("Photos", systemImage: "mappin") {
                Text("B")
            }
            Tab("Locations", systemImage: "camera.fill") {
                Text("C")
            }

        }
    }
}

#Preview {
    ContentView()
}

#Playground {
    _ = 1 + 2
}
