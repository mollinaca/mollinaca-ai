# Copilot Instructions

このファイルはGitHub Copilot CLIの動作を制御するカスタム指示を定義しています。

## プロジェクト情報

**プロジェクト名:** mollinaca-ai  
**説明:** AIエージェント関連のプロジェクト

## Copilotの行動ガイドライン

### コード品質
- すべてのコード変更には、簡潔でわかりやすいコメントを追加してください
- 既存のコード構造やスタイルに準拠してください
- テストを書く際は、既存のテストフレームワークを使用してください

### Git操作
- コミットメッセージは英語で記述し、変更内容を簡潔に説明してください
- 以下の形式でコミットメッセージを作成してください:
  ```
  <type>: <description>
  
  Co-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>
  ```

### ファイル操作
- ファイルを削除する前に確認してください
- 大きなファイルの変更は、複数の小さなコミットに分割してください
- 不要な一時ファイルは作成しないでください

### ドキュメント
- READMEやドキュメント更新は、関連するコード変更と同時に行ってください
- マークダウン形式を使用し、見出しは`#`で階層を表現してください

## 使用禁止

- 本番環境の認証情報やトークンをコミットしないでください
- サードパーティの秘密データを共有しないでください

## 関連リソース

- [GitHub Copilot CLI Documentation](https://docs.github.com/copilot/concepts/agents/about-copilot-cli)
- [Copilot Instructions Best Practices](https://docs.github.com/en/copilot/customizing-copilot/adding-custom-instructions-for-copilot)
