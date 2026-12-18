# Bot 間のやり取りの決まり

Manager Bot・Developer Bot・QA Bot・Harness Bot が共通で従う、指示・報告・確認・記録の決まり。用語は `GLOSSARY.md` に従う。

## 経路

- Bot はすべて同じ GitHub アカウントで操作する。GitHub のメンションやラベルでは他の Bot は起動しない。
- 指示と報告は、受け取る Bot のメインのチャットあての、Orca の 1 回だけの自動実行で渡す。

  ```sh
  orca automations create --name "<種別>-<対象>" --bot "<受け取る Bot>" --once --runs-in chat --prompt "<本文>"
  ```

  `--once` には `--by <ISO 時刻>` が必要なら付ける。詳しくは `orca automations create --help`。
- 指示を出すのは Manager Bot だけ。Developer Bot・QA Bot・Harness Bot は Manager Bot にだけ報告する。
- 最高責任者への確認は Manager Bot だけが Orca のチャットで行う。他の Bot は、答えが要る質問を Manager Bot への報告として送る。

## 指示の本文

Manager Bot が書く。受け取った Bot が追加の質問なしに着手できるように、次をすべて書く。

- **スキル**: 使うスキル（例: Developer Bot なら `implement` か `implement-spec`）
- **対象**: 対象リポジトリと Issue / PR の番号
- **制約**: 守る方針・触ってはいけない範囲
- **成果物**: 何を作れば終わりか（PR、起票した Issue など）
- **証拠**: 完了を示す証拠（PR の URL、CI の結果、コミット）

## 報告の本文

Manager Bot 以外の Bot が書く。

- **対象**: 対象リポジトリと Issue / PR の番号
- **状態**: 完了・回答待ち・停止のどれか
- **結果**: やったことの要約
- **証拠**: PR・CI・Issue・コミットの URL
- **質問**: 回答待ちのときだけ。仕様・チケットで答えが見つからなかったことを書く

## 確認の本文

Manager Bot が最高責任者に、Orca のチャットだけで行う。確認ごとに次の 4 つをすべて書く。

- **論点**: 何を決めてほしいか
- **選択肢**: 取りうる案（2 つ以上）
- **推奨案と理由**: Manager Bot が勧める案と、その根拠
- **影響範囲**: 決定で変わるリポジトリ・Issue・Bot

## 記録

記録はやり取りの本体ではなく、後から経緯を追うための写し。指示・報告・確認を送ったら、そのつど対象の Issue / PR にコメントで記録する。

- 起動のきっかけになった Issue / PR には `orca bot reply`、それ以外には `gh issue comment` / `gh pr comment` を使う。
- 書式:

  ```md
  **[<指示 | 報告 | 確認 | 確認の回答>]** <送り手> → <受け手>

  <本文の要約（上の項目をそのまま）>
  ```

- **確認の記録**: 最高責任者とのチャットのやり取りは、確認と回答の両方を、回答を受けた時点で対象の Issue にコメントで記録する。回答は要約せず原文を引用する。
