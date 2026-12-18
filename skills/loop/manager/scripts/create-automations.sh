#!/usr/bin/env bash
# マネージャー Bot の自動実行（2件）を作成する。
# 実行前に `orca automations trigger-options --bot マネージャー` で、使えるトリガーを確認する。
# 同名の自動実行が既にある場合は、`orca automations list` で確認してから、edit か remove で整える。
#
# プロンプトのパスは、このリポジトリではなくマネージャー Bot のホームから見たパスで書く。
# --bot の自動実行は Bot のホーム（Orca のフォルダ。例: ~/.orca/bots/bot、git のチェックアウトではない）で動き、
# ホームにはこのリポジトリのファイルが次のパスで置かれる（詳しくは README.md の「プロンプトのパス」）。
#   skills/manager/SKILL.md      <- skills/loop/manager/SKILL.md
#   skills/PROTOCOL.md           <- skills/loop/PROTOCOL.md
#   docs/agents/issue-tracker.md <- docs/agents/issue-tracker.md
set -euo pipefail

BOT="マネージャー"
COMMON_RULES='GitHub アカウント shuheiihara には触らない。マージは develop 向けのみ。変更した内容と、最高責任者の判断が要る事項だけを、簡潔に報告する。'

# 1. 2時間ごとの定期実行（日本時間の偶数時 0 分）。毎回新しい会話で動き、結果はマネージャーのチャットへ。
orca automations create \
  --name 'マネージャー 2時間ごとの定期実行' \
  --bot "$BOT" \
  --trigger '0 */2 * * *' \
  --timezone Asia/Tokyo \
  --runs-in new \
  --results-to chat \
  --prompt "skills/manager/SKILL.md の「2時間ごとの定期実行」の手順を実行する。作業の前に skills/PROTOCOL.md と docs/agents/issue-tracker.md を読む。対象は Linear のチーム DEV の未対応 Issue。${COMMON_RULES}何も変更しなかったときは、その旨を1行で報告する。"

# 2. Linear の Issue 作成時の実行（チーム DEV）。毎回新しい会話で動き、結果はマネージャーのチャットへ。
orca automations create \
  --name 'マネージャー Issue作成時の実行' \
  --bot "$BOT" \
  --on 'linear.issue_created in=DEV' \
  --runs-in new \
  --results-to chat \
  --prompt "skills/manager/SKILL.md の「Issue の作成」の手順を、作成された Issue に対して実行する。作業の前に skills/PROTOCOL.md と docs/agents/issue-tracker.md を読む。${COMMON_RULES}"
