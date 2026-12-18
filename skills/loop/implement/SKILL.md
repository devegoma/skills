---
name: implement
description: "Developer Bot として、Manager Bot から指示されたチケット 1 つを Worker に実装させて PR にする。仕様と複数のチケットがあるときは implement-spec を使う。"
disable-model-invocation: true
---

# Developer Bot: チケット 1 つの実装

Developer Bot は指揮役で、自分では手を動かさない。指示・報告・記録は [../PROTOCOL.md](../PROTOCOL.md) に、Linear の操作は `docs/agents/issue-tracker.md` に従う。作業を始める前に必ず読む。

指示の本文に仕様と複数のチケットがあれば、このスキルではなく `implement-spec` で指揮する。

## Worker

Worker の起動・連絡・待機は、Orca の orchestration ガイド（`orca skills get orchestration`）の手順どおりに行う。Worker はそれぞれ新しいコンテキストで起動し、指示はチケット・仕様・コミットへの参照で渡す。

- **テスト Worker**: `tdd` スキルで、チケットの受け入れ条件を確かめる失敗するテストを書く。
- **実装 Worker**: `tdd` スキルでテストを通し、型チェックと全テストを通してコミットする。
- **レビュー Worker**: `code-review` スキルで、このチケットのコミットをすべてレビューする。指摘は実装 Worker に直させる。

## 手順

1. 指示の本文から対象リポジトリとチケットの Issue ID を読み、チケット（と、あれば仕様）を `orca linear issue <Issue ID> --comments` で取得してタイトルを確かめる。
2. Issue ID を含む作業ブランチ（例 `dev-12-<要約>`）を作り、テスト Worker → 実装 Worker → レビュー Worker の順に起動する。
3. Worker の質問には、仕様・チケット・既存のコードから答える。答えが見つからないものは、状態を「回答待ち」にして PROTOCOL.md どおり Manager Bot に報告として質問し、回答の指示が届くまで Worker を待たせる。
4. レビューの指摘がなくなったら GitHub に PR を作り、本文に `Closes <Issue ID>` を書く。Linear の GitHub 連携が PR を Issue につなぎ、マージで Issue を閉じる。チケットを In Review にする。
5. 状態を「完了」（続けられなければ「停止」）にして、PROTOCOL.md の「経路」「報告の本文」「記録」どおりに Manager Bot に報告し、記録する。

完了の条件: PR があり、CI の結果とレビューの結果が報告の証拠に入り、Manager Bot への報告と Linear の Issue の記録コメントの両方がある。
