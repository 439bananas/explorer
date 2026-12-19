import SwiftUI

func not(_ value: Binding<Bool>) -> Binding<Bool> {  // https://stackoverflow.com/questions/59474045/invert-a-boolean-binding I don't care anymore.
    Binding<Bool>(
        get: { !value.wrappedValue },
        set: { value.wrappedValue = !$0 }
    )
}
struct ContentView: View {
    @State var jsonHandler: JSONHandling
    @State private var userName: String = ""

    var body: some View {
        NavigationView()
            .alert(isPresented: jsonHandler.writeError) {
                Alert(
                    title: Text("Warning"),
                    message: Text(
                        "Could not create settings file. Your name will not persist between app restarts."
                    ))
            }
            .task {
                print(jsonHandler.optionsExist)
                jsonHandler.optionsExist.wrappedValue.toggle()
                print(jsonHandler.optionsExist)
            }
            .alert("Welcome to Explorer", isPresented: jsonHandler.optionsExist) {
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

    }
}

/*
#Preview {
    @State var optionsExist: Bool = false
    @State var writeError: Bool = false
    ContentView(jsonHandler: JSONHandling(optionsExist: $optionsExist, writeError: $writeError))
}
*/
