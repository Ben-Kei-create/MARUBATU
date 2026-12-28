import Foundation
#if canImport(UIKit)
import UIKit
#endif

enum Haptics {
    static var isEnabled: Bool {
        if UserDefaults.standard.object(forKey: "vibrationEnabled") == nil {
            return true
        }
        return UserDefaults.standard.bool(forKey: "vibrationEnabled")
    }

    static func tap() {
        impact(.light)
    }

    static func place() {
        impact(.medium)
    }

    static func score(combo: Bool) {
        if combo {
            notify(.success)
            impact(.heavy)
        } else {
            impact(.medium)
        }
    }

    static func win() {
        notify(.success)
    }

    static func lose() {
        notify(.warning)
    }

    static func draw() {
        impact(.soft)
    }

    static func error() {
        notify(.error)
    }

    static func skill() {
        impact(.rigid)
    }

    private static func impact(_ style: ImpactStyle) {
        guard isEnabled else { return }
        #if canImport(UIKit)
        let generator: UIImpactFeedbackGenerator
        switch style {
        case .light:
            generator = UIImpactFeedbackGenerator(style: .light)
        case .medium:
            generator = UIImpactFeedbackGenerator(style: .medium)
        case .heavy:
            generator = UIImpactFeedbackGenerator(style: .heavy)
        case .soft:
            generator = UIImpactFeedbackGenerator(style: .soft)
        case .rigid:
            generator = UIImpactFeedbackGenerator(style: .rigid)
        }
        generator.prepare()
        generator.impactOccurred()
        #endif
    }

    private static func notify(_ type: NotifyType) {
        guard isEnabled else { return }
        #if canImport(UIKit)
        let generator = UINotificationFeedbackGenerator()
        generator.prepare()
        switch type {
        case .success:
            generator.notificationOccurred(.success)
        case .warning:
            generator.notificationOccurred(.warning)
        case .error:
            generator.notificationOccurred(.error)
        }
        #endif
    }

    private enum ImpactStyle {
        case light, medium, heavy, soft, rigid
    }

    private enum NotifyType {
        case success, warning, error
    }
}
