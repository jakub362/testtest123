import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "globe")
                .font(.system(size: 64))
                .foregroundStyle(.tint)
            Text("Hello, World!")
                .font(.largeTitle.bold())
        }
        .padding()
    }
}
