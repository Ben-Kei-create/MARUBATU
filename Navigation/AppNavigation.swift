import Foundation

enum GameMode: Hashable {
    case vsAI
    case twoPlayer
}

enum GameOutcome: Hashable {
    case win
    case loss
    case draw
}

enum AIDifficulty: String, CaseIterable, Hashable {
    case easy
    case normal
    case hard

    var title: String {
        switch self {
        case .easy: return "やさしい"
        case .normal: return "ふつう"
        case .hard: return "つよい"
        }
    }

    var subtitle: String {
        switch self {
        case .easy: return "まずはライン完成を楽しむ"
        case .normal: return "攻守のバランスが取れた相手"
        case .hard: return "先読みとスキルで本気の勝負"
        }
    }
}

enum NavigationDestination: Hashable {
    case modeSelection
    case tutorial
    case howToPlay
    case gameplay(mode: GameMode)
    case skillSelection
    case skillTargetSelection(skill: String)
    case result(outcome: GameOutcome, score: Int, bonus: Int)
    case stats
    case settings
    case store
    case legal(kind: LegalDocumentKind)

    func hash(into hasher: inout Hasher) {
        switch self {
        case .modeSelection:
            hasher.combine("modeSelection")
        case .tutorial:
            hasher.combine("tutorial")
        case .howToPlay:
            hasher.combine("howToPlay")
        case .gameplay(let mode):
            hasher.combine("gameplay")
            hasher.combine(mode == .vsAI ? "vsAI" : "twoPlayer")
        case .skillSelection:
            hasher.combine("skillSelection")
        case .skillTargetSelection(let skill):
            hasher.combine("skillTargetSelection")
            hasher.combine(skill)
        case .result(let outcome, let score, let bonus):
            hasher.combine("result")
            hasher.combine(outcome)
            hasher.combine(score)
            hasher.combine(bonus)
        case .stats:
            hasher.combine("stats")
        case .settings:
            hasher.combine("settings")
        case .store:
            hasher.combine("store")
        case .legal(let kind):
            hasher.combine("legal")
            hasher.combine(kind)
        }
    }

    static func == (lhs: NavigationDestination, rhs: NavigationDestination) -> Bool {
        switch (lhs, rhs) {
        case (.modeSelection, .modeSelection): return true
        case (.tutorial, .tutorial): return true
        case (.howToPlay, .howToPlay): return true
        case (.gameplay(let lhsMode), .gameplay(let rhsMode)): return lhsMode == rhsMode
        case (.skillSelection, .skillSelection): return true
        case (.skillTargetSelection(let l), .skillTargetSelection(let r)): return l == r
        case (.result(let lo, let ls, let lb), .result(let ro, let rs, let rb)):
            return lo == ro && ls == rs && lb == rb
        case (.stats, .stats): return true
        case (.settings, .settings): return true
        case (.store, .store): return true
        case (.legal(let lhsKind), .legal(let rhsKind)): return lhsKind == rhsKind
        default: return false
        }
    }
}

enum LegalDocumentKind: Hashable {
    case privacyPolicy
    case termsOfUse
}
