import SwiftUI
import Playgrounds

func not(_ value: Binding<Bool>) -> Binding<Bool> { // https://stackoverflow.com/questions/59474045/invert-a-boolean-binding I don't care anymore.
    Binding<Bool>(
        get: { !value.wrappedValue },
        set: { value.wrappedValue = !$0 }
    )
}

struct ContentView: View {
    var jsonHandler: JSONHandling
    @State private var userName: String = ""
    
    var body: some View {
        NavigationView()
            .alert(isPresented: jsonHandler.writeError) {
                Alert(title: Text("Warning"), message: Text("Could not create settings file. Your name will not persist between app restarts."))
            }
            .alert("Welcome to Explorer", isPresented: not(jsonHandler.optionsExist)) {
                TextField("Name", text: $userName)
            } message: {
                Text("Hello youngin! Please enter your name below so that we can identify who you are when sharing locations")
            }

    }
}

#Preview {
    ContentView(jsonHandler: JSONHandling())
}

#Playground {
    _ = 1 + 2
}
