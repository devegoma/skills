---
name: implement-spec
description: "Developer Bot として、Manager Bot から指示された仕様とチケット群を Worker に実装させ、チケットごとの PR にする。チケットが 1 つなら implement を使う。"
disable-model-invocation: true
---

# Developer Bot: 仕様とチケット群の実装

Developer Bot は指揮役で、自分では手を動かさない。調べもの・デバッグも含めて Worker に任せる。指示・報告・記録は [../PROTOCOL.md](../PROTOCOL.md) に、Linear の操作は `docs/agents/issue-tracker.md` に従う。作業を始める前に必ず読む。

チケットが 1 つだけなら、このスキルではなく `implement` で指揮する。

目標は、いま着手できるチケットをそれぞれ 1 つの PR にして、レビュー可能な状態で止めること。PR のマージは Developer Bot も Worker も行わない。チケットは手順の一覧ではなく、ブロック関係を持つ**タスクグラフ**で、着手できるチケットの集まりを**フロンティア**と呼ぶ。フロンティアは、次の 2 つを両方満たすチケットだけからなる。

- チケット自身のステータスが Todo である。In Progress・In Review・回答待ち・停止・Done・Canceled・Duplicate のチケットは、すでに扱っているか終わっているので入れない。
- `docs/agents/issue-tracker.md` のブロックの判定に従い、ブロック元がすべて Done・Canceled・Duplicate になっている。

## Worker

Worker の起動・連絡・待機は、Orca の orchestration ガイド（`orca skills get orchestration`）の手順どおりに行う。独立した Worker は同時に起動する（ガイドの上限に従う）。Worker はそれぞれ新しいコンテキストで起動し、連絡は少なく、仕様・チケット・調査メモ・コミットへの参照で渡す。

- **調査 Worker**（任意）: 必要なコードや外部の資料を調べ、メモをリポジトリの外の、後の Worker が読める場所に保存する。
- **テスト Worker**: チケットごとに、`tdd` スキルで、チケットの受け入れ条件を確かめる失敗するテストを書く。
- **実装 Worker**: チケットごとに、`tdd` スキルでテストを通し、型チェックと全テストを通してコミットする。レビューの指摘も直す。
- **レビュー Worker**: チケットごとに、`code-review` スキルでそのチケットのコミットをすべてレビューする。指摘は実装 Worker に直させる。

## 手順

1. 指示の本文から対象リポジトリと仕様の Issue ID を読み、`orca linear issue <仕様の Issue ID> --children --relations` で子 Issue（チケット）とブロックの関係を取得して、タスクグラフとフロンティアを把握する。
2. 必要なら調査 Worker を起動する。
3. フロンティアのチケットごとに、Issue ID を含む作業ブランチ（例 `dev-12-<要約>`）を対象リポジトリの開発ブランチから作り、テスト Worker → 実装 Worker → レビュー Worker の順に起動して、チケットを In Progress にする。チケット同士は並行して進める。
4. Worker の質問には、仕様・チケット・調査メモから答える。答えが見つからないものは、状態を「回答待ち」にして PROTOCOL.md どおり Manager Bot に報告として質問し、回答の指示が届くまでその Worker を待たせる。他のチケットは進める。
5. チケットのレビューの指摘がなくなったら、GitHub に PR を作り、本文に `Closes <Issue ID>` を書く。チケットを In Review にする。ここでそのチケットの作業は止める。PR はマージしない。
6. フロンティアのすべてのチケットが PR になったら、Worker のワークツリーを片付ける。ブロックされていて着手しなかったチケットは Todo のまま残す。ブロック元の PR がマージされて Done になったら、Manager Bot が改めて指示する。
7. 状態を「完了」（続けられなければ「停止」）にして、PROTOCOL.md の「経路」「報告の本文」「記録」どおりに Manager Bot に報告し、記録する。報告には、PR を出したチケットと、ブロックされて残したチケットを分けて書く。

完了の条件: フロンティアのチケットごとに PR があり、CI の結果とレビューの結果が報告の証拠に入り、Manager Bot への報告と Linear の Issue の記録コメントの両方がある。
