import SwiftUI

struct ResultView: View {
    @Binding var navigationPath: [NavigationDestination]
    let outcome: GameOutcome
    let score: Int
    let bonus: Int
    @EnvironmentObject private var gameSession: GameSessionStore
    @State private var appear = false

    var body: some View {
        ZStack {
            FuturisticBackground()
            ParticleField(particleCount: outcome == .win ? 22 : 10, color: accent)

            VStack(spacing: 0) {
                Spacer()

                ZStack {
                    Circle()
                        .fill(
                            RadialGradient(
                                gradient: Gradient(colors: [
                                    accent.opacity(0.22),
                                    Color.clear
                                ]),
                                center: .center,
                                startRadius: 0,
                                endRadius: 150
                            )
                        )
                        .frame(width: 300, height: 300)
                        .scaleEffect(appear ? 1 : 0.82)

                    VStack(spacing: DesignSystem.spacing.lg) {
                        Text(title)
                            .font(.app(size: 48, weight: .thin))
                            .tracking(2.0)
                            .foregroundColor(accent)
                            .shadow(color: accent.opacity(0.6), radius: 20)

                        VStack(spacing: 6) {
                            Text("スコア \(score)")
                                .font(.app(size: 20, weight: .light))
                                .foregroundColor(DesignSystem.colors.textPrimary)

                            Text("ボーナス +\(bonus)")
                                .font(.app(size: 16, weight: .light))
                                .foregroundColor(DesignSystem.colors.accentBlue)
                        }
                    }
                    .opacity(appear ? 1 : 0)
                    .offset(y: appear ? 0 : 16)
                }

                Spacer()

                VStack(spacing: DesignSystem.spacing.lg) {
                    GradientButton(
                        label: L.playAgain,
                        action: rematch
                    )

                    GlassButton(
                        label: "統計を見る",
                        action: { navigationPath.append(.stats) }
                    )

                    GlassButton(
                        label: L.backToModeSelect,
                        action: {
                            navigationPath.removeLast()
                            if !navigationPath.isEmpty {
                                navigationPath.removeLast()
                            }
                        }
                    )
                }
                .padding(DesignSystem.spacing.lg)
            }
        }
        .onAppear {
            withAnimation(.spring(response: 0.46, dampingFraction: 0.78)) {
                appear = true
            }
        }
    }

    private var title: String {
        switch outcome {
        case .win:
            return L.youWin
        case .loss:
            return L.youLose
        case .draw:
            return "引き分け"
        }
    }

    private var accent: Color {
        switch outcome {
        case .win:
            return DesignSystem.colors.accentBlue
        case .loss:
            return DesignSystem.colors.accentPurple
        case .draw:
            return DesignSystem.colors.textPrimary
        }
    }

    private func rematch() {
        Haptics.tap()
        gameSession.rematch()
        navigationPath.removeLast()
    }
}

#Preview {
    VStack {
        ResultView(navigationPath: .constant([]), outcome: .win, score: 24, bonus: 14)
    }
    .environmentObject(GameSessionStore())
}
