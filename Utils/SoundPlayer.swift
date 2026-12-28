import Foundation
#if canImport(AudioToolbox)
import AudioToolbox
#endif

enum SoundPlayer {
    static var isEnabled: Bool {
        if UserDefaults.standard.object(forKey: "soundEnabled") == nil {
            return true
        }
        return UserDefaults.standard.bool(forKey: "soundEnabled")
    }

    static func place() {
        play(1104)
    }

    static func score() {
        play(1057)
    }

    static func win() {
        play(1025)
    }

    static func lose() {
        play(1053)
    }

    static func tap() {
        play(1104)
    }

    private static func play(_ soundID: UInt32) {
        guard isEnabled else { return }
        #if canImport(AudioToolbox)
        AudioServicesPlaySystemSound(soundID)
        #endif
    }
}
