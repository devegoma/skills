# Orca 上での実行

環境変数 `ORCA_CLI_COMMAND` が設定されている場合に、オーケストレーターがこのファイルに従う。以下の `ORCA` は `ORCA_CLI_COMMAND` の値に置き換える。ここに書いた内容が [SKILL.md](../SKILL.md) の記述と異なる場合は、こちらを優先する。

## Orca のガイドを読む

最初に `ORCA skills get orchestration` を実行し、出力されたガイドを読む。ワーカーの起動、連絡、待ち方、障害時の対応は、このファイルに書いたこと以外はガイドに従う。

## ワーカーを起動する

- テスト・実装・レビューの各エージェントは、`ORCA orchestration worker-start --environment local` で Orca ワーカーとして起動する。`--agent` は、ユーザーが指定したエージェントがあればそれ、なければ自分と同じエージェントにする。
- タスクの説明はファイルに書き、`--spec-file` で渡す。説明には、SKILL.md の 3 で決めた指示内容（担当手順ファイルと Git 運用ルールのファイルの絶対パスを含む）と、成果物と完了を示す証拠を書く。
- worktree は自分で作らない。タスクの最初のワーカー（テストエージェント）を `--worktree new-child --name <タスク名>` で起動し、Orca に worktree を作らせる。同じタスクの実装エージェントとレビューエージェントは、その worktree を `--worktree <selector>` で指定して起動する。selector は `ORCA worktree list` で確認する。作業ブランチは、テストエージェントが worktree の中で最新の `origin/develop` から作成する。
- 独立したタスクのワーカーは、同時に 4 つ程度まで起動する。
- 起動したらターンを終え、Orca に起こされるのを待つ。

## 依存タスクを開始する

Orca のタスク DAG（`task-create --deps`）では依存を表現しない。DAG では、依存先のワーカーが報告しただけで後続タスクが開始されるためである。依存先の PR が `develop` にマージされたことをオーケストレーターが確認してから、後続タスクのワーカーを起動する。

## 判断要求に答える

ワーカーは判断要求を `ask` で送ってくる。

1. 仕様に答えがある場合は、その記述を引用して `ORCA orchestration reply --id <message_id>` で答える。
2. 仕様に答えがない場合は、暫定決定をせず、先にユーザーに質問する。質問には、論点、選択肢、推奨案と理由、影響範囲を書く。ユーザーの回答を待つ間は、`ORCA orchestration send --to dispatch:<dispatch_id> --thread-id <message_id>` で、ユーザーに確認中であることをワーカーに伝える。
3. ユーザーの回答を得たら `reply` でワーカーに返し、決定ログに記録する。元の Issue にもコメントで記録する。

Orca 上では暫定決定を作らないため、レビューエージェントへの指示では「人間の回答を待っている暫定決定はない」と伝える。

## 報告を受け取り、追加指示を出す

- ワーカーは `worker_done` で報告する。報告内容は SKILL.md の 3 に従って実物と照合する。失敗として報告されたタスクを完了扱いにしない。
- CI 失敗の修正依頼を受けたら、その PR を作った実装エージェントに `ORCA orchestration send --to dispatch:<dispatch_id>` で修正を指示する。終了済みのワーカーは、追加タスクとして再開される。

## 片付ける

マージが済んだタスクの worktree は、`ORCA worktree rm` で削除する。使い方は `ORCA worktree rm --help` で確認する。
