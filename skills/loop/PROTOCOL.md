# Bot 間のやり取りの決まり

Manager Bot・Developer Bot・QA Bot・Harness Bot が共通で従う、指示・報告・確認・記録の決まり。用語は `GLOSSARY.md` に従う。課題は Linear で管理し、操作は `docs/agents/issue-tracker.md` に従う。

## Bot 名

`--to "bot:<Bot 名>"` には、役割に対応する Orca 上の Bot 名を渡す。Bot 名はこの表でだけ定義し、各スキルはこの表を参照する。

| 役割 | Orca 上の Bot 名 |
| --- | --- |
| Manager Bot | マネージャー |
| Developer Bot | 開発エンジニア |
| QA Bot | QA エンジニア |
| Harness Bot | ハーネスエンジニア |

## 経路

- Bot はすべて同じ GitHub と Linear のアカウントで操作する。メンションやラベルでは他の Bot は起動しない。
- 指示・報告・確認は、受け取る Bot あてに `orca orchestration send` で渡す。

  ```sh
  orca orchestration send --to "bot:<受け取る Bot の Orca 上の Bot 名>" --type handoff --subject "<種別>-<対象>" --body-file <本文のファイル>
  ```

  - `--to` の `bot:` の後ろは「Bot 名」の表の Orca 上の Bot 名にする。
  - `--type` は、指示と報告は `handoff`、答えを求める質問は `question` にする。`status` は受け取る Bot を起こさないので使わない。詳しくは `orca orchestration send --help`。
  - `--subject` は `<種別>-<対象>` の 1 つの規則で付ける。種別は「記録」の種別（`指示`・`報告`・`異常の通知`）。対象は Linear の Issue ID（例 `DEV-12`）か、Issue のない PR なら `<リポジトリ>#<PR の番号>` とし、番号がない QA Bot の報告は `<リポジトリ>@<実行 ID>`、異常の通知は異常のキーにする。
- 指示を出すのは Manager Bot だけ。Developer Bot・QA Bot・Harness Bot は Manager Bot にだけ報告する。
- 最高責任者への確認は Manager Bot だけが Orca のチャットで行う。他の Bot は、答えが要る質問を Manager Bot への報告として送る。

## 指示の本文

Manager Bot が書く。受け取った Bot が追加の質問なしに着手できるように、次をすべて書く。

- **スキル**: 使うスキル（例: Developer Bot なら `implement` か `implement-spec`）
- **対象**: 対象リポジトリと Linear の Issue ID、PR があれば PR の番号
- **制約**: 守る方針・触ってはいけない範囲
- **成果物**: 何を作れば終わりか（PR、起票した Linear の Issue など）
- **証拠**: 完了を示す証拠（PR の URL、CI の結果、コミット）

## 報告の本文

Manager Bot 以外の Bot が書く。

- **対象**: 対象リポジトリと Linear の Issue ID、PR があれば PR の番号
- **状態**: 完了・回答待ち・停止のどれか。これは Bot の実行の結果で、Issue のステータスとは別（下の「記録」を参照）
- **結果**: やったことの要約
- **証拠**: PR・CI・Issue・コミットの URL
- **質問**: 回答待ちのときだけ。仕様・チケットで答えが見つからなかったことを書く

## 確認の本文

Manager Bot が最高責任者に、Orca のチャットだけで行う。確認ごとに次の 4 つをすべて書く。

- **論点**: 何を決めてほしいか
- **選択肢**: 取りうる案（2 つ以上）
- **推奨案と理由**: Manager Bot が勧める案と、その根拠
- **影響範囲**: 決定で変わるリポジトリ・Linear の Issue・Bot

## 記録

記録はやり取りの本体ではなく、後から経緯を追うための写し。指示・報告・確認・異常の通知を送ったら、そのつど対象の Linear の Issue にコメントで記録する（`orca linear comment add <Issue ID> --body-file -`）。対象が Linear の Issue のない PR だけのときは、その PR に記録する。

- PR への記録は、起動のきっかけになった PR なら `orca bot reply`、それ以外なら `gh pr comment` を使う。
- 記録を書いても、Issue のステータスは変えない。報告の状態（完了・停止など）は Bot の実行の結果で、Issue が解決したことを表さない。Issue のステータスは、その Issue の作業の実際の段階（PR のマージで Done、など）に合わせて、各スキルの手順が決めたときだけ変える。
- 書式:

  ```md
  **[<指示 | 報告 | 確認 | 確認の回答 | 異常の通知>]** <送り手> → <受け手>

  <本文の要約（上の項目をそのまま）>
  ```

- **異常の通知の記録**: Manager Bot が Harness Bot に異常を通知したときの記録。手順と本文の 1 行目のキーは `manager` スキルの「異常の検知」に従う。
- **確認の記録**: 最高責任者とのチャットのやり取りは、確認と回答の両方を、回答を受けた時点で対象の Linear の Issue にコメントで記録する。回答は要約せず原文を引用する。
