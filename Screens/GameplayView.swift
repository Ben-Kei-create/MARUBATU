import SwiftUI
#if canImport(UIKit)
import UIKit
#endif

struct GameplayView: View {
    @Binding var navigationPath: [NavigationDestination]
    let mode: GameMode
    @StateObject private var vm: GameViewModel
    @State private var energyPulse = false
    @State private var armedSkill: SkillData?
    @State private var showCelebration = false
    @State private var skillHint: String?

    init(
        navigationPath: Binding<[NavigationDestination]>,
        mode: GameMode,
        viewModel: GameViewModel? = nil
    ) {
        _navigationPath = navigationPath
        self.mode = mode
        _vm = StateObject(wrappedValue: viewModel ?? GameViewModel(mode: mode))
    }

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

                    IconButton(
                        iconName: "chart.bar.fill",
                        action: { navigationPath.append(.stats) }
                    )

                    IconButton(
                        iconName: "ellipsis",
                        action: { navigationPath.append(.settings) }
                    )
                }
                .padding(.horizontal, DesignSystem.spacing.xl)
                .padding(.top, DesignSystem.spacing.sm)
                .padding(.bottom, DesignSystem.spacing.sm)

                ZStack(alignment: .top) {
                    HStack(alignment: .top, spacing: DesignSystem.spacing.xl) {
                        PlayerScorePanel(
                            isPlayer: true,
                            score: vm.playerScore,
                            isTurn: vm.currentPlayer == .x && !vm.isAITurn,
                            label: mode == .twoPlayer ? "P1" : "YOU"
                        )

                        Spacer()

                        PlayerScorePanel(
                            isPlayer: false,
                            score: vm.opponentScore,
                            isTurn: vm.currentPlayer == .o,
                            label: mode == .twoPlayer ? "P2" : "AI"
                        )
                    }

                    TurnStatusView(title: turnStatusTitle, accent: currentTurnAccent)
                        .accessibilityLabel(vm.turnLabel)
                }
                .padding(.horizontal, DesignSystem.spacing.lg)
                .padding(.top, 2)
                .padding(.bottom, DesignSystem.spacing.md)

                Spacer(minLength: DesignSystem.spacing.xs)

                GeometryReader { proxy in
                    let layout = boardLayout(in: proxy.size)
                    GameBoard(
                        marks: vm.board,
                        selectedIndex: vm.lastPlacedIndex,
                        highlightedIndices: boardHighlightCells,
                        frozenIndices: vm.frozenCells,
                        scoringLines: vm.scoringLineSegments,
                        scoringPlayer: vm.scoringLinePlayer,
                        scoringAnimationID: vm.scoringPulseID,
                        cellSize: layout.cellSize,
                        spacing: layout.spacing,
                        boardPadding: 0
                    ) { index in
                        handleBoardTap(at: index)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .opacity(vm.isAITurn ? 0.92 : 1)
                    .allowsHitTesting(!vm.isAITurn && !vm.isGameOver)
                }

                Spacer(minLength: DesignSystem.spacing.xs)

                VStack(alignment: .leading, spacing: 10) {
                    HStack(spacing: 8) {
                        Image(systemName: "bolt.fill")
                            .font(.system(size: 14, weight: .light))
                            .foregroundColor(DesignSystem.colors.accentBlue)

                        Text(L.energy)
                            .font(.app(size: 12, weight: .light))
                            .foregroundColor(DesignSystem.colors.textSecondary)
                            .tracking(0.5)

                        Spacer()

                        Text("\(displayedEnergy) / 10")
                            .font(.app(size: 12, weight: .medium))
                            .foregroundColor(DesignSystem.colors.textPrimary.opacity(0.86))
                            .monospacedDigit()
                    }

                    EnergyBar(current: displayedEnergy, max: 10)
                        .scaleEffect(energyPulse ? 1.045 : 1)
                        .animation(.spring(response: 0.18, dampingFraction: 0.55), value: energyPulse)

                    if let skillHint {
                        Text(skillHint)
                            .font(.app(size: 11, weight: .medium))
                            .foregroundColor(DesignSystem.colors.accentBlue)
                            .frame(maxWidth: .infinity, alignment: .leading)
                    } else if let armedSkill {
                        Text("\(armedSkill.displayName)の対象を盤面で選んでください")
                            .font(.app(size: 11, weight: .medium))
                            .foregroundColor(DesignSystem.colors.accentBlue)
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }

                    SkillDockView(
                        energy: displayedEnergy,
                        isAITurn: vm.isAITurn || vm.isGameOver,
                        armedSkill: armedSkill,
                        onSelect: selectSkill
                    )
                }
                .padding(.horizontal, 14)
                .padding(.vertical, 13)
                .background(
                    RoundedRectangle(cornerRadius: 15)
                        .fill(DesignSystem.colors.darkBgSecondary.opacity(0.86))
                        .overlay(
                            RoundedRectangle(cornerRadius: 15)
                                .fill(
                                    LinearGradient(
                                        colors: [
                                            DesignSystem.colors.accentBlue.opacity(0.1),
                                            DesignSystem.colors.glass.opacity(0.54),
                                            DesignSystem.colors.accentPurple.opacity(0.08)
                                        ],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 15)
                                .stroke(
                                    LinearGradient(
                                        colors: [
                                            DesignSystem.colors.accentBlue.opacity(0.34),
                                            DesignSystem.colors.textSecondary.opacity(0.16),
                                            DesignSystem.colors.accentPurple.opacity(0.26)
                                        ],
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    ),
                                    lineWidth: 1
                                )
                        )
                        .shadow(color: DesignSystem.colors.accentBlue.opacity(0.15), radius: 20, y: 8)
                )
                .padding(.horizontal, DesignSystem.spacing.lg)
                .padding(.top, DesignSystem.spacing.sm)
                .padding(.bottom, DesignSystem.spacing.md)
            }

            if let event = vm.scoringEvent {
                ScoreBurstView(event: event)
                    .id(event.id)
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
                    .allowsHitTesting(false)
                    .transition(.scale(scale: 0.82).combined(with: .opacity))
                    .zIndex(5)
            }

            if showCelebration {
                WinCelebrationView(outcome: vm.resultOutcome, mode: mode)
                    .transition(.opacity.combined(with: .scale(scale: 0.94)))
                    .zIndex(8)
            }
        }
        .animation(.spring(response: 0.28, dampingFraction: 0.72), value: vm.scoringEvent?.id)
        .animation(.spring(response: 0.36, dampingFraction: 0.78), value: showCelebration)
        .onAppear {
            if vm.isGameOver, case .gameplay = navigationPath.last {
                vm.resetGame()
            }
        }
        .onChange(of: vm.isGameOver) { _, isGameOver in
            guard isGameOver else { return }
            celebrateThenShowResult()
        }
        .onChange(of: vm.energyPulseID) { _, _ in
            pulseEnergy()
        }
        .onChange(of: vm.scoringEvent?.id) { _, _ in
            guard let event = vm.scoringEvent else { return }
            playScoreFeedback(for: event)
        }
        .onChange(of: vm.lastPlacedIndex) { _, index in
            guard index != nil else { return }
            Haptics.place()
            SoundPlayer.place()
        }
    }

    private var displayedEnergy: Int {
        mode == .twoPlayer ? vm.energy : vm.playerEnergy
    }

    private func celebrateThenShowResult() {
        showCelebration = true
        switch vm.resultOutcome {
        case .win:
            Haptics.win()
            SoundPlayer.win()
        case .loss:
            Haptics.lose()
            SoundPlayer.lose()
        case .draw:
            Haptics.draw()
        }

        Task { @MainActor in
            try? await Task.sleep(nanoseconds: 1_150_000_000)
            navigateToResultIfNeeded()
        }
    }

    private func navigateToResultIfNeeded() {
        let result = NavigationDestination.result(
            outcome: vm.resultOutcome,
            score: vm.resultScore,
            bonus: vm.totalBonus
        )

        if navigationPath.last != result {
            navigationPath.append(result)
        }
    }

    private var turnStatusTitle: String {
        if vm.isGameOver {
            switch vm.resultOutcome {
            case .win:
                return mode == .twoPlayer ? "P1 WIN" : "YOU WIN"
            case .loss:
                return mode == .twoPlayer ? "P2 WIN" : "YOU LOSE"
            case .draw:
                return "DRAW"
            }
        }

        if vm.isAITurn {
            return "AI TURN"
        }

        switch mode {
        case .vsAI:
            return vm.currentPlayer == .x ? "YOUR TURN" : "AI TURN"
        case .twoPlayer:
            return vm.currentPlayer == .x ? "P1 TURN" : "P2 TURN"
        }
    }

    private var currentTurnAccent: Color {
        vm.currentPlayer == .o ? DesignSystem.colors.accentPurple : DesignSystem.colors.accentBlue
    }

    private var boardHighlightCells: Set<Int> {
        if !vm.winningCells.isEmpty {
            return vm.winningCells
        }
        return armedSkill == nil ? vm.scoringHighlightCells : []
    }

    private func selectSkill(_ skill: SkillData) {
        guard !vm.isAITurn, !vm.isGameOver else { return }
        guard vm.canActivateSkill(skill.name) else {
            skillHint = "エネルギーが足りません"
            Haptics.error()
            pulseEnergy()
            Task { @MainActor in
                try? await Task.sleep(nanoseconds: 1_200_000_000)
                if skillHint == "エネルギーが足りません" {
                    skillHint = nil
                }
            }
            return
        }

        Haptics.tap()
        skillHint = nil
        withAnimation(.spring(response: 0.22, dampingFraction: 0.72)) {
            armedSkill = armedSkill?.name == skill.name ? nil : skill
        }
    }

    private func handleBoardTap(at index: Int) {
        if let armedSkill {
            let before = displayedEnergy
            vm.activateSkill(armedSkill.name, boardIndex: index)
            if displayedEnergy == before {
                skillHint = "その対象には使えません"
                Haptics.error()
            } else {
                Haptics.skill()
                SoundPlayer.score()
                skillHint = nil
            }
            withAnimation(.spring(response: 0.22, dampingFraction: 0.72)) {
                self.armedSkill = nil
            }
        } else {
            vm.placeMark(at: index)
        }
    }

    private func pulseEnergy() {
        energyPulse = true
        Task { @MainActor in
            try? await Task.sleep(nanoseconds: 180_000_000)
            energyPulse = false
        }
    }

    private func playScoreFeedback(for event: ScoringEvent) {
        Haptics.score(combo: event.lineCount >= 2)
        SoundPlayer.score()
    }

    private func boardLayout(in size: CGSize) -> (cellSize: CGFloat, spacing: CGFloat) {
        let spacing: CGFloat = size.width < 360 ? 8 : 12
        let maxWidth = max(220, size.width - 8)
        let maxHeight = max(260, size.height - 8)
        let cellFromWidth = (maxWidth - spacing * 3) / 4
        let cellFromHeight = (maxHeight - spacing * 4) / 5
        let cellSize = min(72, max(48, min(cellFromWidth, cellFromHeight)))
        return (cellSize, spacing)
    }
}

private struct SkillDockView: View {
    let energy: Int
    let isAITurn: Bool
    let armedSkill: SkillData?
    let onSelect: (SkillData) -> Void

    var body: some View {
        VStack(spacing: 8) {
            HStack(spacing: 8) {
                ForEach(skillsAvailable.prefix(2)) { skill in
                    skillButton(skill)
                }
            }
            HStack(spacing: 8) {
                ForEach(skillsAvailable.suffix(2)) { skill in
                    skillButton(skill)
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .center)
    }

    private func skillButton(_ skill: SkillData) -> some View {
        FooterSkillButton(
            icon: skill.icon,
            cost: skill.cost,
            isAvailable: energy >= skill.cost && !isAITurn,
            isArmed: armedSkill?.name == skill.name,
            label: skill.displayName,
            action: { onSelect(skill) }
        )
    }
}

private struct FooterSkillButton: View {
    let icon: String
    let cost: Int?
    let isAvailable: Bool
    let isArmed: Bool
    let label: String
    let action: () -> Void
    @State private var isPressed = false

    var body: some View {
        Button(action: action) {
            ZStack(alignment: .topTrailing) {
                RoundedRectangle(cornerRadius: 12)
                    .fill(DesignSystem.colors.darkBgSecondary.opacity(0.86))
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(
                                LinearGradient(
                                    colors: [
                                        accent.opacity(isArmed ? 0.22 : 0.08),
                                        DesignSystem.colors.glass.opacity(0.62)
                                    ],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(
                                accent.opacity(isAvailable ? (isArmed ? 0.78 : 0.38) : 0.14),
                                lineWidth: isArmed ? 1.4 : 1
                            )
                    )
                    .shadow(color: accent.opacity(isArmed ? 0.42 : 0.12), radius: isArmed ? 18 : 8)

                HStack(spacing: 8) {
                    Image(systemName: icon)
                        .font(.system(size: 16, weight: .light))
                        .foregroundColor(isAvailable ? accent : DesignSystem.colors.textSecondary.opacity(0.42))

                    Text(label)
                        .font(.app(size: 11, weight: .medium))
                        .foregroundColor(isAvailable ? DesignSystem.colors.textPrimary : DesignSystem.colors.textSecondary.opacity(0.55))
                        .lineLimit(1)
                        .minimumScaleFactor(0.7)

                    Spacer(minLength: 0)
                }
                .padding(.horizontal, 10)
                .frame(maxWidth: .infinity, maxHeight: .infinity)

                if let cost {
                    Text("\(cost)")
                        .font(.app(size: 12, weight: .medium))
                        .foregroundColor(isAvailable ? DesignSystem.colors.onAccent : DesignSystem.colors.textSecondary.opacity(0.55))
                        .frame(width: 26, height: 22)
                        .background(
                            UnevenRoundedRectangle(
                                topLeadingRadius: 0,
                                bottomLeadingRadius: 10,
                                bottomTrailingRadius: 0,
                                topTrailingRadius: 12
                            )
                            .fill(accent.opacity(isAvailable ? 0.55 : 0.16))
                        )
                }
            }
            .frame(maxWidth: .infinity)
            .frame(height: 48)
            .scaleEffect(isPressed ? 0.97 : 1)
            .opacity(isAvailable ? 1 : 0.62)
        }
        .buttonStyle(PlainButtonStyle())
        .accessibilityLabel(label)
        .onLongPressGesture(minimumDuration: 0.01, perform: {}) { pressed in
            isPressed = pressed
        }
    }

    private var accent: Color {
        icon == "snowflake" || icon == "arrow.clockwise"
            ? DesignSystem.colors.accentPurple
            : DesignSystem.colors.accentBlue
    }
}

private struct TurnStatusView: View {
    let title: String
    let accent: Color
    @State private var pulse = false

    var body: some View {
        VStack(spacing: 10) {
            Text(title)
                .font(.app(size: 16, weight: .medium))
                .foregroundColor(DesignSystem.colors.textPrimary)
                .tracking(3.2)
                .lineLimit(1)
                .minimumScaleFactor(0.72)
                .shadow(color: accent.opacity(0.82), radius: 13)
                .shadow(color: DesignSystem.colors.textPrimary.opacity(0.18), radius: 3)

            Circle()
                .fill(accent.opacity(0.92))
                .frame(width: 7, height: 7)
                .shadow(color: accent.opacity(0.95), radius: pulse ? 16 : 8)
                .scaleEffect(pulse ? 1.24 : 0.86)
        }
        .frame(maxWidth: 170)
        .padding(.top, 3)
        .onAppear {
            withAnimation(.easeInOut(duration: 1.2).repeatForever(autoreverses: true)) {
                pulse = true
            }
        }
    }
}

private struct ScoreBurstView: View {
    let event: ScoringEvent
    @State private var lift: CGFloat = 18
    @State private var glow = false

    var body: some View {
        VStack(spacing: 8) {
            Text(event.title)
                .font(.app(size: event.lineCount >= 2 ? 24 : 18, weight: .thin))
                .tracking(1.6)
                .foregroundColor(DesignSystem.colors.textPrimary)
                .shadow(color: accent.opacity(0.9), radius: 16)

            HStack(spacing: 8) {
                Image(systemName: event.lineCount >= 2 ? "bolt.badge.clock.fill" : "plus")
                    .font(.system(size: 13, weight: .medium))

                Text("+\(event.totalPoints)")
                    .font(.app(size: 20, weight: .semibold))

                Text(event.subtitle)
                    .font(.app(size: 12, weight: .light))
                    .opacity(0.72)
            }
            .foregroundColor(DesignSystem.colors.textPrimary)
            .padding(.vertical, 9)
            .padding(.horizontal, 14)
            .background(
                Capsule()
                    .fill(.ultraThinMaterial)
                    .overlay(
                        Capsule()
                            .fill(accent.opacity(glow ? 0.26 : 0.14))
                    )
            )
            .overlay(
                Capsule()
                    .stroke(accent.opacity(0.75), lineWidth: 1)
            )
        }
        .padding(.horizontal, 18)
        .offset(y: lift)
        .onAppear {
            withAnimation(.spring(response: 0.34, dampingFraction: 0.76)) {
                lift = -8
            }

            withAnimation(.easeInOut(duration: 0.42).repeatCount(2, autoreverses: true)) {
                glow = true
            }
        }
    }

    private var accent: Color {
        event.player == .x ? DesignSystem.colors.accentBlue : DesignSystem.colors.accentPurple
    }
}

private struct WinCelebrationView: View {
    let outcome: GameOutcome
    let mode: GameMode
    @State private var burst = false

    var body: some View {
        ZStack {
            DesignSystem.colors.darkBg.opacity(0.28)
                .ignoresSafeArea()

            VStack(spacing: 12) {
                Text(title)
                    .font(.app(size: 34, weight: .thin))
                    .tracking(3)
                    .foregroundColor(accent)
                    .shadow(color: accent.opacity(0.7), radius: 18)
                    .scaleEffect(burst ? 1.04 : 0.86)

                Text(subtitle)
                    .font(.app(size: 14, weight: .light))
                    .foregroundColor(DesignSystem.colors.textSecondary)
            }
            .padding(.horizontal, 28)
            .padding(.vertical, 22)
            .background(
                RoundedRectangle(cornerRadius: 22)
                    .fill(.ultraThinMaterial)
                    .overlay(
                        RoundedRectangle(cornerRadius: 22)
                            .stroke(accent.opacity(0.45), lineWidth: 1)
                    )
            )
        }
        .onAppear {
            withAnimation(.spring(response: 0.38, dampingFraction: 0.7)) {
                burst = true
            }
        }
    }

    private var title: String {
        switch outcome {
        case .win:
            return mode == .twoPlayer ? "P1 WIN" : "NEXUS"
        case .loss:
            return mode == .twoPlayer ? "P2 WIN" : "NICE TRY"
        case .draw:
            return "DRAW"
        }
    }

    private var subtitle: String {
        switch outcome {
        case .win:
            return "ラインがつながった"
        case .loss:
            return "次の一手で取り返そう"
        case .draw:
            return "互角の勝負でした"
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
}

#Preview {
    GameplayView(navigationPath: .constant([]), mode: .vsAI)
}
