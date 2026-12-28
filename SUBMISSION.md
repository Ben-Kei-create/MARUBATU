# NEXUS（MARUBATU）— 申請前チェック

状態: App Store 提出向けの品質上げと監査まで完了。**この環境では Xcode ビルドをしていません。** Mac で最終確認してください。

## このブランチで入れたこと
- 本番アイコン `1024×1024` 不透明 RGB を `AppIcon.appiconset` に配置
- 対局の手触り改善（配置アニメ、ライン演出、勝敗演出、ハプティクス、効果音、ターン表示）
- スキル4種をすべて対戦画面から使えるようにし、LOCKED の空き枠を削除
- 勝利 / 敗北 / 引き分けの成績保存と、ホームからの統計画面
- リマッチで盤面を即リセット
- AI の強さを3段階にし、プレイヤーと AI のエネルギーを分離
- ライト / ダーク両対応の配色
- デプロイターゲットを iOS 17.0 に変更
- 表示名を NEXUS に設定
- サポート / プライバシーの公式 URL をアプリ内から開けるようにした
- 対戦後の案内表記を「広告」から「おしらせ」に変更

## Xcode でのビルド手順
1. `git fetch && git checkout cursor/app-store-quality-up-3ffc`
2. `open marubatu.xcodeproj`（XcodeGen 不要）
3. 署名チームを確認し、実機かシミュレータで起動
4. 確認点:
   - アイコンがホーム画面で欠けていないこと
   - AI対戦を数局遊び、配置・ライン・勝敗演出・リマッチ
   - スキル4種がエネルギー消費つきで動くこと
   - 統計に勝敗分が残ること
   - 設定の効果音 / 振動オフ
   - 設定と規約画面からサポート / プライバシー URL が開くこと
   - 対戦後の「おしらせ」と購入・復元
   - iPhone / iPad、ライト / ダーク
5. Product > Archive → Distribute（バージョン 1.0 / ビルド 1、Bundle ID `com.fumiaki.nexus`）

## 本人の作業として残っているもの
- 課金アイテム `com.marubatu.nexus.adfree`（非消耗型）を App Store Connect で作成し、1.0 の提出に含める
- `AppStore_Metadata.md` の文言・URL を App Store Connect に転記
- スクリーンショット（iPhone と iPad）
- 必要ならビルド番号を上げる

## 広告について
AdMob / ATT / SKAdNetwork は未使用です。差し替えるテスト広告 ID はありません。
