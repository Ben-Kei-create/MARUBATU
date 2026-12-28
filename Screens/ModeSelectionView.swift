import SwiftUI

struct ModeSelectionView: View {
    @Binding var navigationPath: [NavigationDestination]
    @AppStorage("aiDifficulty") private var aiDifficultyRaw = AIDifficulty.normal.rawValue

    var body: some View {
        ZStack {
            FuturisticBackground()

            VStack(spacing: 0) {
                HStack {
                    IconButton(
                        iconName: "chevron.left",
                        action: { navigationPath.removeLast() }
                    )

                    Spacer()
                }
                .padding(.horizontal, DesignSystem.spacing.xl)
                .padding(.vertical, DesignSystem.spacing.lg)

                ScrollView(.vertical, showsIndicators: false) {
                    VStack(spacing: DesignSystem.spacing.lg) {
                        Text(L.chooseMode)
                            .font(DesignSystem.typography.titleFont)
                            .tracking(2.5)
                            .foregroundColor(DesignSystem.colors.textPrimary)
                            .padding(.bottom, DesignSystem.spacing.sm)

                        ModeCard(
                            icon: "sparkles",
                            title: "詰めNEXUS",
                            subtitle: "◯×から始める戦術チュートリアル",
                            action: {
                                navigationPath.append(.tutorial)
                            }
                        )

                        ModeCard(
                            icon: "cpu",
                            title: L.vsAI,
                            subtitle: L.vsAIDesc,
                            action: {
                                navigationPath.append(.gameplay(mode: .vsAI))
                            }
                        )

                        difficultyPicker

                        ModeCard(
                            icon: "person.2.fill",
                            title: L.twoPlayerMode,
                            subtitle: L.twoPlayerDesc,
                            action: {
                                navigationPath.append(.gameplay(mode: .twoPlayer))
                            }
                        )
                    }
                    .frame(maxWidth: 322)
                    .frame(maxWidth: .infinity)
                    .padding(.top, DesignSystem.spacing.xl)
                    .padding(.bottom, DesignSystem.spacing.xxl)
                }
            }
        }
    }

    private var selectedDifficulty: AIDifficulty {
        AIDifficulty(rawValue: aiDifficultyRaw) ?? .normal
    }

    private var difficultyPicker: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("AIの強さ")
                .font(.app(size: 12, weight: .medium))
                .foregroundColor(DesignSystem.colors.textSecondary)
                .tracking(0.6)

            HStack(spacing: 8) {
                ForEach(AIDifficulty.allCases, id: \.self) { difficulty in
                    Button(action: {
                        Haptics.tap()
                        aiDifficultyRaw = difficulty.rawValue
                    }) {
                        VStack(spacing: 4) {
                            Text(difficulty.title)
                                .font(.app(size: 13, weight: .medium))
                            Text(difficulty.subtitle)
                                .font(.app(size: 9, weight: .light))
                                .lineLimit(2)
                                .multilineTextAlignment(.center)
                        }
                        .foregroundColor(
                            selectedDifficulty == difficulty
                                ? DesignSystem.colors.onAccent
                                : DesignSystem.colors.textSecondary
                        )
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 10)
                        .padding(.horizontal, 6)
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(
                                    selectedDifficulty == difficulty
                                        ? DesignSystem.colors.accentBlue
                                        : DesignSystem.colors.glass
                                )
                        )
                    }
                    .buttonStyle(PlainButtonStyle())
                    .accessibilityLabel(difficulty.title)
                }
            }
        }
    }
}

#Preview {
    ModeSelectionView(navigationPath: .constant([]))
}
