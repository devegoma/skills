# manager の自動実行

マネージャー Bot が使う Orca の自動実行（automation）を、再作成できる形で管理する。

| 名前 | 起動の条件 | やること |
| --- | --- | --- |
| マネージャー 2時間ごとの定期実行 | 日本時間の偶数時 0 分（cron `0 */2 * * *`） | `manager` スキルの「2時間ごとの定期実行」 |
| マネージャー Issue作成時の実行 | Linear のチーム `DEV` で Issue が作成されたとき（`linear.issue_created`） | `manager` スキルの「Issue の作成」 |

どちらも、毎回新しい会話で動き、結果はマネージャーのチャットに届く。

## プロンプトのパス

プロンプトに書くパスは、このリポジトリのパスではなく、マネージャー Bot のホームから見たパスにする。`--bot` で作った自動実行は、Bot のホーム（Orca が Bot ごとに持つフォルダ。例: `~/.orca/bots/bot`）を作業フォルダにして動き、このリポジトリのチェックアウトでは動かないため。ホームには、このリポジトリのファイルが次のパスで置かれている。

| ホームでのパス（プロンプトに書く） | このリポジトリでのパス |
| --- | --- |
| `skills/manager/SKILL.md` | `skills/loop/manager/SKILL.md` |
| `skills/PROTOCOL.md` | `skills/loop/PROTOCOL.md` |
| `docs/agents/issue-tracker.md` | `docs/agents/issue-tracker.md` |

`skills/loop/` の下のスキルは、ホームでは `skills/` の直下に置く。そうすると、`manager` スキルの中の相対リンク `../PROTOCOL.md` も、ホームとこのリポジトリのどちらでも同じファイルを指す。ホームに置くスキルの構成を変えたら、この表とスクリプトのプロンプトを合わせる。

## 作成

`create-automations.sh` を実行する。実行前に、同名の自動実行がないか `orca automations list` で確認する。

## 変更

定義を変えたら、このスクリプトを更新してから、Orca 側の自動実行を `orca automations edit` で合わせる。
