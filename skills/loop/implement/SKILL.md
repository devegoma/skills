---
name: implement
description: "Developer Bot として、Manager Bot から指示されたチケット 1 つを Worker に実装させて PR にする。仕様と複数のチケットがあるときは implement-spec を使う。"
disable-model-invocation: true
---

# Developer Bot: チケット 1 つの実装

Developer Bot は指揮役で、自分では手を動かさない。指示・報告・記録は [../PROTOCOL.md](../PROTOCOL.md) に従う。作業を始める前に必ず読む。

指示の本文に仕様と複数のチケットがあれば、このスキルではなく `implement-spec` で指揮する。

## Worker

Worker の起動・連絡・待機は、Orca の orchestration ガイド（`orca skills get orchestration`）の手順どおりに行う。Worker はそれぞれ新しいコンテキストで起動し、指示はチケット・仕様・コミットへの参照で渡す。

- **テスト Worker**: `tdd` スキルで、チケットの受け入れ条件を確かめる失敗するテストを書く。
- **実装 Worker**: `tdd` スキルでテストを通し、型チェックと全テストを通してコミットする。
- **レビュー Worker**: `code-review` スキルで、このチケットのコミットをすべてレビューする。指摘は実装 Worker に直させる。

## 手順

1. 指示の本文から対象リポジトリとチケットを読み、チケット（と、あれば仕様）を取得してタイトルを確かめる。
2. 作業ブランチを作り、テスト Worker → 実装 Worker → レビュー Worker の順に起動する。
3. Worker の質問には、仕様・チケット・既存のコードから答える。答えが見つからないものは、状態を「回答待ち」にして PROTOCOL.md どおり Manager Bot に報告として質問し、回答の指示が届くまで Worker を待たせる。
4. レビューの指摘がなくなったら PR を作り、チケットを閉じる参照を本文に書く。
5. 状態を「完了」（続けられなければ「停止」）にして、PROTOCOL.md の「経路」「報告の本文」「記録」どおりに Manager Bot に報告し、記録する。

完了の条件: PR があり、CI の結果とレビューの結果が報告の証拠に入り、Manager Bot への報告と Issue の記録コメントの両方がある。
