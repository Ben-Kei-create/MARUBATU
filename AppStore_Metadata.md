# NEXUS（MARUBATU）App Store メタデータ

申請時に App Store Connect へ転記するための原稿です。表示名は **NEXUS**、内部呼称は MARUBATU です。

## 基本情報

| 項目 | 値 |
| --- | --- |
| 名前（日本語） | NEXUS |
| 名前（英語） | NEXUS |
| サブタイトル（日本語） | ○×を、戦略で。 |
| サブタイトル（英語） | Tic-Tac-Toe, remade. |
| Bundle ID | `com.fumiaki.nexus` |
| SKU（例） | `nexus-marubatu-ios` |
| プライマリ言語 | 日本語 |
| カテゴリ | ゲーム / ボード |
| 年齢制限 | 4+ |
| 価格 | 無料（アプリ内課金あり） |
| バージョン | 1.0 |
| 著作権 | 2026 GiveTex |
| 対応 | iPhone / iPad、iOS 17.0 以降 |

## キーワード

日本語（100文字以内）:

```
まるばつ,三目並べ,マルバツ,ボードゲーム,対戦,AI,パズル,戦略,2人,スキル
```

英語:

```
tictactoe,strategy,board,puzzle,AI,multiplayer,nexus,skill,match,grid
```

## プロモーションテキスト

日本語:

```
4×5の盤面でラインを重ね、スキルで形勢をひっくり返す。○×の気持ちよさを、もう一段深く。
```

英語:

```
A 4×5 strategy twist on Tic-Tac-Toe. Chain lines, spend energy, and swing the board with skills.
```

## 説明文

### 日本語

```
NEXUSは、○×をベースにした4×5の戦略ボードゲームです。

横・縦・斜めに3つ以上並べると得点。複数ラインを同時に完成させるとボーナスが入ります。先に30点へ届くか、盤面が埋まったときの合計点で勝敗が決まります。

ターンごとにエネルギーがたまり、スキルで盤面を動かせます。
・ラインブレイク：選んだ行または列を消す
・カラー変更：相手のマークを自分の色へ
・エリア凍結：2×2を一時的に置けなくする
・リセット：2×2を空に戻す

モード
・AI対戦（やさしい / ふつう / つよい）
・2人プレイ
・詰めNEXUS（ルールとスキルのチュートリアル）

特徴
・置いた瞬間のアニメーションとライン演出
・勝敗・引き分けの成績を端末内に保存
・ライト / ダークの両方で読みやすい画面
・アカウント登録なし。成績と設定は端末内だけに保存

広告について
外部の広告SDKは使っていません。対戦後に表示される案内は、広告非表示の買い切り購入の紹介です。購入するとこの案内は出なくなります。

サポート
https://www.givetex.org/apps/marubatu/support/

プライバシーポリシー
https://www.givetex.org/apps/marubatu/privacy/
```

### English

```
NEXUS is a 4×5 strategy board game built on Tic-Tac-Toe.

Score by lining up three or more marks horizontally, vertically, or diagonally. Completing multiple lines in one move awards a combo bonus. Reach 30 points first, or finish with the higher score when the board is full.

Each turn grants energy for skills:
- Line Break: clear a row or column
- Color Change: convert opposing marks
- Area Freeze: lock a 2×2 area
- Reset: empty a 2×2 area

Modes: vs AI (Easy / Normal / Hard), local 2-player, and a tactics tutorial.

Match results stay on device. No account is required. This app does not use a third-party ads SDK. The post-match notice promotes a one-time ad-free purchase.

Support: https://www.givetex.org/apps/marubatu/support/
Privacy: https://www.givetex.org/apps/marubatu/privacy/
```

## URL

| 用途 | URL |
| --- | --- |
| サポート URL | https://www.givetex.org/apps/marubatu/support/ |
| プライバシーポリシー URL | https://www.givetex.org/apps/marubatu/privacy/ |
| マーケティング URL | https://www.givetex.org/apps/marubatu/ |
| 問い合わせ | https://www.givetex.org/contact/ |

## App のプライバシー（チェックリスト）

App Store Connect の「App のプライバシー」では、次の方針で回答します。

- トラッキング: なし
- データの収集: なし（デベロッパまたは第三者へ送信しない）
- アカウント登録: なし
- 第三者広告 SDK: なし（AdMob / ATT / SKAdNetwork は未使用）
- アプリ内課金: あり。決済情報は Apple が処理し、開発者はカード情報を受け取らない
- 端末内保存: 成績、効果音/振動設定、チュートリアル既読、購入状態（UserDefaults）
- Privacy Manifest: `Resources/PrivacyInfo.xcprivacy`
  - `NSPrivacyTracking` = false
  - Required Reason API: UserDefaults `CA92.1`
- 暗号化: `ITSAppUsesNonExemptEncryption` = NO（独自暗号なし。HTTPS と Apple 標準 API のみ）

申告の目安:

| 質問 | 回答 |
| --- | --- |
| データを収集していますか | いいえ |
| トラッキングに使用しますか | いいえ |
| 第三者の広告 SDK | いいえ |

※ 将来 AdMob などを入れる場合は、このチェックリストとプライバシーポリシーを更新してください。

## アプリ内課金

| 項目 | 値 |
| --- | --- |
| 参照名 | 広告非表示パス |
| 製品 ID | `com.marubatu.nexus.adfree` |
| 種類 | 非消耗型 |
| 説明 | 対戦後の案内表示を非表示にします |

提出前に App Store Connect で同じ製品 ID を作成し、1.0 の提出に含めてください。

## 審査メモ（App Review Notes）

```
NEXUS is a free 4x5 strategy board game. No login is required.

How to review:
1. Launch the app and wait for the short splash.
2. Tap PLAY. First launch opens the tactics tutorial; later launches open mode select.
3. Choose AI match or 2-player. AI difficulty can be changed on the mode screen.
4. Place marks on the 4x5 board. Lines of 3+ score. Energy unlocks four skills on the dock.
5. After a match, a result screen offers Rematch, Stats, and Mode Select.

Ads / IAP:
- This build does not use AdMob, ATT, or SKAdNetwork.
- After some matches, a first-party notice appears promoting the optional non-consumable “ad-free” purchase (com.marubatu.nexus.adfree). It is labeled おしらせ, not a third-party ad.
- Restore is available in Store and Settings.
- If the IAP product is not yet created in App Store Connect, the purchase button shows as unavailable; the rest of the game remains fully playable.

Privacy / Support:
- Privacy: https://www.givetex.org/apps/marubatu/privacy/
- Support: https://www.givetex.org/apps/marubatu/support/
- No account, no tracking, scores stored only on device.

Contact: https://www.givetex.org/contact/
```

## スクリーンショット案

1. タイトル（NEXUS / PLAY）
2. モード選択と AI の強さ
3. 対戦中（ターン表示・スキルドック・ライン演出）
4. 勝利リザルト
5. 統計（勝利・敗北・引き分け）
6. チュートリアル
7. iPad の対戦画面

## 広告 / ATT / テスト ID

- AdMob アプリ ID: なし
- GADApplicationIdentifier: なし
- SKAdNetworkItems: なし
- ATT（NSUserTrackingUsageDescription）: なし
- 差し替えが必要なテスト広告 ID: **なし**

Mac 側で広告 ID を本番へ切り替える作業はありません。
