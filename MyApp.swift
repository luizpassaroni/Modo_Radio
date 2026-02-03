import SwiftUI

@main
struct MyApp: App {
    var body: some Scene {
        WindowGroup {
            ListaCanais()
        }
    }
}

enum Layout {
    static let backgroundColor: Color =  Color(red: 32/255, green: 28/255, blue: 28/255)
}
