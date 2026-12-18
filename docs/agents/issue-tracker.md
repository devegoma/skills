# Issue tracker: Linear

課題（Issue・仕様・チケット）は Linear で管理する。コードと PR は GitHub に置く。

- **チーム**: `Devegoma`（キー `DEV`）。Issue ID は `DEV-12` の形。
- **プロジェクト**: 対象リポジトリごとに 1 つ。プロジェクト名はリポジトリ名（例 `dailygreen`）。起票では必ず `--project` を付ける。
- **ツール**: Orca の `orca linear` コマンドを使う。オプションの詳細は `orca linear <コマンド> --help` で確かめる。`orca linear` が使えない環境では、Linear の MCP ツール（`save_issue`・`list_issues`・`save_comment` など）で同じ操作をする。
- **PR との連携**: Linear の GitHub 連携で Issue と PR をつなぐ。PR の本文に Issue ID を書く（閉じるなら `Closes DEV-12`、参照だけなら `Refs DEV-12`）。ブランチ名に Issue ID を入れてもよい。
- **GitHub Issue との同期**: プロジェクトの Issue は、対象リポジトリの GitHub Issue と双方向に同期される。Linear に起票すると同じ内容の GitHub Issue が自動でできる。Issue の操作（起票・コメント・ラベル・ステータス・クローズ）は Linear だけで行い、同期でできた GitHub Issue には触れない。GitHub 側で閉じると Linear 側も Canceled になる。重複の確認も Linear の Issue だけを見る。

## 操作

- **作成**: `orca linear create --team DEV --project <プロジェクト> --title "..." --body-file - --label <ラベル>`。複数行の本文は標準入力（ヒアドキュメント）で渡す。
- **参照**: `orca linear issue DEV-12 --comments --relations`。子 Issue も要るときは `--children`、すべては `--full`。
- **一覧**: `orca linear list-issues --team DEV --project <プロジェクト> --state <ステータス> --label <ラベル> --json`。キーワード検索は `--query`、閉じたものを含めるときは `--include-archived`。ページが続くときは返った `--cursor` で次を取る。
- **サブ Issue**: 作成時に `--parent DEV-10`。既存の Issue は `orca linear save-issue DEV-12 --parent-id DEV-10`。
- **ブロック**: `orca linear relation add DEV-12 --related DEV-11 --type blocked-by`（DEV-11 が DEV-12 をブロックする）。チケットは、ブロックしている Issue がすべて Done・Canceled・Duplicate のどれかになったら着手できる。数えるには `orca linear issue DEV-12 --relations` で blocked-by の相手のステータスを見る。
- **コメント**: `orca linear comment add DEV-12 --body-file -`。
- **ラベル**: 追加は `orca linear label add DEV-12 --label <ラベル>`、外すのは `orca linear label remove`。`label set` は全ラベルを置き換えるので、1 つだけ変えるときは使わない。
- **ステータス**: `orca linear status set DEV-12 --to "In Progress"`。名前は `orca linear team states --team DEV` の表記どおりに書く。
- **優先度**: `orca linear priority set DEV-12 --to urgent|high|medium|low`。
- **担当**: `orca linear assignee set DEV-12 --me`。
- **クローズ**: 理由をコメントしてから、`status set --to Done`（完了）、`Canceled`（対応しない）、`Duplicate`（重複。先に `relation add --type duplicate-of` で元の Issue につなぐ）のどれかにする。

起票先のプロジェクトは対象リポジトリのものにする。

## ステータス

| ステータス | 意味 |
| --- | --- |
| Backlog | 未トリアージ・未計画 |
| Todo | 未着手（着手してよい） |
| In Progress | 作業中 |
| In Review | PR がレビュー待ち |
| 回答待ち | 質問や確認の答えを待っている |
| 停止 | 続けられず止まっている |
| Done | 完了 |
| Canceled | 対応しない |
| Duplicate | 重複 |

## Pull requests as a triage surface

**PRs as a request surface: no.** _（外部の PR を要望として扱うなら `yes` にする。`/triage` がこの値を読む。）_

`yes` のときは、PR を Linear の Issue に起票し直してからトリアージする。PR の読み書きは `gh pr view` / `gh pr comment` を使う。

## When a skill says "publish to the issue tracker"

上の「作成」で Linear の Issue を作る。

## When a skill says "fetch the relevant ticket"

上の「参照」で読む。

## Wayfinding operations

`/wayfinder` で使う。**map** は 1 つの Issue で、チケットはその**子 Issue**。

- **Map**: ラベル `wayfinder:map` の Issue。本文に Notes / Decisions so far / Fog を持つ。
- **Child ticket**: map の子 Issue（`--parent <map>`）。ラベルは `wayfinder:<type>`（`research`/`prototype`/`grilling`/`task`）。着手したら担当を自分にする。
- **Blocking**: 上の「ブロック」。
- **Frontier query**: `orca linear list-issues --parent-id <map> --assignee null --json` で担当のない子 Issue を取り、Done・Canceled・Duplicate のものと、未完了の blocked-by があるものを除く。map の順で最初のものを選ぶ。
- **Claim**: `orca linear assignee set <id> --me`。セッションの最初の書き込みにする。
- **Resolve**: 答えをコメントし、Done にし、map の `## Decisions so far` に要点とリンクを足す（`save-issue <map> --body-file -` で本文を更新）。
