import SwiftUI
import AVFoundation

@main
struct MeowboardApp: App {
    init() {
        #if !os(macOS)
        // A soundboard should play even when the ringer/silent switch is on.
        try? AVAudioSession.sharedInstance().setCategory(.playback, mode: .default)
        try? AVAudioSession.sharedInstance().setActive(true)
        #endif
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
