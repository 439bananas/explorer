import SwiftUI

struct ContentView: View {
    @State var jsonHandler: JSONHandling
    @State private var userName: String = ""
    @State private var noOptionsExist: Bool = false  // This is an ugly solution, so let's go through what I wanted to solve
    // I wanted to split some of the functionality into its own file, hence JSONHandling and its existence
    // Unfortunately, even though the noOptionsExist field does exist in JSONHandling and it seems to propogate up the stack, the alert seems to always display
    // Even though this is significantly more latent than I would have liked, at least it's reliable at only showing when it should
    // And of course
    @State private var writeError: Bool = false

    var body: some View {
        NavigationView()
            .alert(isPresented: $writeError) {
                Alert(
                    title: Text("Warning"),
                    message: Text(
                        "Could not create settings file. Your name will not persist between app restarts."
                    ))
            }
            .alert("Welcome to Explorer", isPresented: $noOptionsExist) {  // Ideally, we want to turn noOptionsExist into a single identifier
                TextField("Name", text: $userName)

                Button {
                    // store this in json but only if name actually exists
                    jsonHandler.set(options: ConfigOptions(name: $userName.wrappedValue))
                } label: {
                    Text("OK")
                }
                .disabled(userName.isEmpty)

            } message: {
                Text(
                    "Hello youngin! Please enter your name below so that we can identify who you are when sharing locations"
                )
            }
            .task {
                noOptionsExist = jsonHandler.noOptionsExist.wrappedValue
                writeError = jsonHandler.writeError.wrappedValue
            }

    }
}

/*
#Preview {
    @State var optionsExist: Bool = false
    @State var writeError: Bool = false
    ContentView(jsonHandler: JSONHandling(noOptionsExist: $noOptionsExist, writeError: $writeError))
}
*/
