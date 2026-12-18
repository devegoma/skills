# manager の自動実行

マネージャー Bot が使う Orca の自動実行（automation）を、再作成できる形で管理する。

| 名前 | 起動の条件 | やること |
| --- | --- | --- |
| マネージャー 2時間ごとの定期実行 | 日本時間の偶数時 0 分（cron `0 */2 * * *`） | `manager` スキルの「2時間ごとの定期実行」 |
| マネージャー Issue作成時の実行 | Linear のチーム `DEV` で Issue が作成されたとき（`linear.issue_created`） | `manager` スキルの「Issue の作成」 |

どちらも、毎回新しい会話で動き、結果はマネージャーのチャットに届く。

## 作成

`create-automations.sh` を実行する。実行前に、同名の自動実行がないか `orca automations list` で確認する。

## 変更

定義を変えたら、このスクリプトを更新してから、Orca 側の自動実行を `orca automations edit` で合わせる。
