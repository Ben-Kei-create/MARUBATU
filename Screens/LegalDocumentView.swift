import SwiftUI

struct LegalDocumentView: View {
    @Binding var navigationPath: [NavigationDestination]
    let kind: LegalDocumentKind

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

                    Text(title)
                        .font(.app(size: 16, weight: .semibold))
                        .foregroundColor(DesignSystem.colors.textPrimary)
                        .tracking(0.5)

                    Spacer()

                    Color.clear.frame(width: 44, height: 44)
                }
                .padding(.horizontal, DesignSystem.spacing.xl)
                .padding(.vertical, DesignSystem.spacing.md)

                ScrollView(.vertical, showsIndicators: false) {
                    VStack(alignment: .leading, spacing: DesignSystem.spacing.lg) {
                        Text(bodyText)
                            .font(.app(size: 14, weight: .light))
                            .foregroundColor(DesignSystem.colors.textSecondary)
                            .lineSpacing(6)
                            .frame(maxWidth: .infinity, alignment: .leading)

                        if kind == .privacyPolicy {
                            Link("公式プライバシーポリシーを開く", destination: AppLinks.privacy)
                                .font(.app(size: 14, weight: .medium))
                                .foregroundColor(DesignSystem.colors.accentBlue)
                        }

                        Link("サポートページを開く", destination: AppLinks.support)
                            .font(.app(size: 14, weight: .medium))
                            .foregroundColor(DesignSystem.colors.accentBlue)
                    }
                    .padding(DesignSystem.spacing.lg)
                }
            }
        }
    }

    private var title: String {
        switch kind {
        case .privacyPolicy:
            return "プライバシーポリシー"
        case .termsOfUse:
            return "利用規約"
        }
    }

    private var bodyText: String {
        switch kind {
        case .privacyPolicy:
            return """
            MARUBATUは、プレイ体験の改善とアプリ内機能のために、端末内にゲーム成績、設定、購入状態を保存します。

            アカウント登録、氏名、メールアドレス、連絡先などの入力は求めません。外部の広告SDKや分析ツールは使用しておらず、データを外部に送信しません。

            アプリ内購入（広告非表示）の決済は、AppleのApp Storeが処理します。

            最新のプライバシーポリシー: https://www.givetex.org/apps/marubatu/privacy/
            サポート: https://www.givetex.org/apps/marubatu/support/
            """
        case .termsOfUse:
            return """
            MARUBATUは、個人で楽しむための戦略ボードゲームです。

            アプリの不正な改変、リバースエンジニアリング、ゲーム進行や購入状態の不正操作は禁止します。アプリ内購入を行う場合、購入処理と返金はApp Storeの規約に従います。

            本アプリは、予告なく機能、表示、価格、提供内容を変更する場合があります。
            """
        }
    }
}

#Preview {
    LegalDocumentView(navigationPath: .constant([]), kind: .privacyPolicy)
}
