# Glossary

## 開発組織

- **最高責任者**: 人間のユーザー。方針・要件・最終承認を担う。
- **Bot**: Orca 上で独立して起動する AI エージェント。Manager Bot、Developer Bot、QA Bot、Harness Bot の 4 つがある。Bot 同士は Manager Bot を介してつながる。
- **Manager Bot**: 開発組織を統括する Bot。優先順位付け・意思決定・進捗管理を行い、最高責任者への報告と確認を一手に担う唯一の Bot。
- **Developer Bot**: Inner Loop を回す Bot。自分では手を動かさず、Worker を指揮する。
- **QA Bot**: Outer Loop を回す Bot。
- **Harness Bot**: Meta Loop を回す Bot。
- **Worker**: Developer Bot が作業ごとに起動する使い捨てのエージェント（テスト Worker、実装 Worker、レビュー Worker）。Bot ではない。
- _避ける語_: Developer Bot の Worker を「サブ Bot」と呼ばない。

## やり取り

- **指示**: Manager Bot が他の Bot に作業を渡すこと。GitHub ではなく Orca を通して渡す。
- **報告**: Bot が Manager Bot に結果や質問を返すこと。指示と同じく Orca を通す。
- **確認**: Manager Bot が最高責任者に承認や判断を求めること。最高責任者は Orca のチャットでのみ答える。
- **記録**: 指示・報告・確認のやり取りを、対象の Issue や PR にコメントとして書き残したもの。やり取りの本体ではない。
- **異常**: 開発プロセスが自力で進まなくなった状態。同じ失敗の繰り返し、長時間の回答待ち、同種のバグの再発など。Harness Bot を起動するきっかけになる。

## ループ

- **Inner Loop**: チケットをテスト・実装・レビューして統合ブランチに入れる開発のループ。
- **Outer Loop**: 検証環境のソフトウェアを探索的テストやファジングで検証し、バグを起票するループ。
- **Meta Loop**: Bot の作業記録を分析し、スキル・Hooks・CI などの開発ハーネスを改善するループ。
- **対象リポジトリ**: ループが開発・検証するアプリのリポジトリ。複数ある。
- **ハーネスリポジトリ**: Bot のスキルの正本を置くリポジトリ（`devegoma/skills`）。変更するのは Harness Bot だけ。
