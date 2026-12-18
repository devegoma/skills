# skills

このリポジトリは、個人的に使用する各種スキルの定義を管理するためのものです。
作成の都度、ここに追加していきます

## ディレクトリ構成

- `skills/loop/`: Orca の Bot（Manager・Developer・QA・Harness）で Inner・Outer・Meta の 3 つのループを回すためのスキル。いまは [mattpocock/skills](https://github.com/mattpocock/skills) の `skills/engineering` のスキルを、コミット `61703f8` の時点からそのままコピーしています（MIT License、`skills/loop/LICENSE-mattpocock-skills`）。
- `archive/skills/`: これまで作ってきた個人用のスキル。`skills/loop/` を作る前に退避したもの。
- `docs/agents/`: エージェントが参照する、Issue の管理先・triage 用ラベル・ドメイン文書の設定。
- `GLOSSARY.md`: 開発組織とループの用語集。

## skills/loop のスキル

code-review、codebase-design、diagnosing-bugs、domain-modeling、grill-with-docs、implement、implement-spec、improve-codebase-architecture、pr、prototype、research、retro、setup-matt-pocock-skills、tdd、to-spec、to-tickets、triage、wayfinder

このほか、同じコミットの `skills/productivity` から、上のスキルが呼び出す grilling と writing-for-agents、および teach と wait-what をコピーしています。engineering の ask-matt と wizard は入れていません。

## archive/skills のスキル

- [plan-checklist](archive/skills/plan-checklist/): 作業計画書とチェックリストを作成・更新します。作成・更新後は [yomiyasu](https://github.com/nanaism/yomiyasu) スキルで日本語を推敲します。
- [architecture-flow](archive/skills/architecture-flow/): リポジトリのアーキテクチャと代表的な動作フローを、コード上の根拠付きで解説します。
- [architecture-flow-html](archive/skills/architecture-flow-html/): リポジトリの構成と代表的な動作フローをコードから調べ、日本語の HTML ファイルにまとめます。
- [explain-flow](archive/skills/explain-flow/): 選択中の関数や処理のコードフロー、分岐、状態変化を根拠付きで解説します。
- [dependency-audit-fix](archive/skills/dependency-audit-fix/): パッケージマネージャーを検出し、依存関係の脆弱性監査と互換性を保つ自動修正を繰り返して、結果をテーブルで報告します。
- [issue-tdd-orchestrator](archive/skills/issue-tdd-orchestrator/): GitHub Issue のタスクを分解し、テスト・実装・レビューの各エージェントを指揮して、TDD で PR 作成、CI 確認、develop へのマージまで進めます。仕様にない判断は暫定決定して進め、Issue のコメントで人間に意見を求めます。
- [release-qa](archive/skills/release-qa/): develop から作られた検証環境の最新リリースを、探索・検知・起票の 3 エージェントで QA します。変更箇所を優先して画面ファジングし、再現できた異常を重複確認のうえ Issue に起票して、テスト結果を qa-results ブランチに記録します。
- [tdd-from-plan](archive/skills/tdd-from-plan/): 作業計画書の未完了項目を選び、TDDで実装して検証結果と進捗を計画書へ記録します。コード変更時は `tdd` スキル（[mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/engineering/tdd)）と [ponytail](https://github.com/DietrichGebert/ponytail/tree/main/skills/ponytail) スキルを事前に読み込みます。
