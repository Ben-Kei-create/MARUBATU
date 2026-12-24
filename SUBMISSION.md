# MARUBATU (NEXUS) — 申請前チェック

状態: 申請直前の準備まで（2026-12-24, Claude）。**このブランチはまだXcodeでビルドしていません。**

## このブランチで直したこと
- アプリ内のプライバシーポリシーに、開発メモ（「App Store申請時には…最新化してください」）がそのまま表示されていたので削除し、実態（外部SDKなし・決済はApp Store）に合わせた文面に変更
- 暗号化申告 NO を追加
- PrivacyInfo・アイコン・課金（広告非表示）は既に入っていました

## Xcodeでのビルド手順
1. `git clone https://github.com/Ben-Kei-create/MARUBATU.git && cd MARUBATU && git checkout claude/submission-prep`（既にあるなら `git fetch && git checkout claude/submission-prep`）
2. Xcodeで直接開けます（XcodeGen不要）
3. `open marubatu.xcodeproj` → 実機かシミュレータで起動確認
4. 確認点：
- ゲームを数回終えると出る「広告」画面（自社の広告非表示の案内）と、購入・復元
- 設定画面の利用規約・プライバシーポリシー
- iPadでの表示（iPad対応ONのため、iPadのスクリーンショットも必要）
5. Product > Archive → Distribute（バージョン 1.0 / ビルド 1、Bundle ID `com.fumiaki.nexus`）

## 本人の作業として残っているもの
- 課金アイテム com.marubatu.nexus.adfree（非消耗型）を App Store Connect で作成し、1.0 の提出に含める
- ホーム画面の名前が今は「marubatu」（ターゲット名）。NEXUS などにするなら Build Settings の INFOPLIST_KEY_CFBundleDisplayName を設定
- 「広告」画面は外部の広告ではなく自社の購入案内。審査で紛らわしいと言われたら表記を「おしらせ」等に変える
- App Store Connect 登録・サポート/プライバシーURL・スクリーンショット
