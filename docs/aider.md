# aider の使い方ガイド

> GitHub Copilot と連携してコードを効率的に生成・改善するためのツール

---

## 📌 はじめに

aider は、GitHub Copilot と連携してコードを生成・改善するための CLI ツールです。  
プロジェクトの構造や設定に合わせて、コードの作成・修正・レビューをサポートします。

---

## 🛠️ インストール

```bash
npm install -g aider
```

---

## 🧰 セットアップ

1. **.env ファイルの準備**  
   Bitwarden から GitHub PAT を取得するための設定ファイルを用意します。  
   `.env.example` を参考に `.env` ファイルを作成してください。

   ```env
   BW_EMAIL=your-email@example.com
   ```

2. **aider の初期設定**  
   以下のコマンドで初期設定を行います。

   ```bash
   aider init
   ```

   - 信頼されたディレクトリを指定
   - 言語サーバー（LSP）の設定
   - カスタム指示ファイルの配置

---

## 🚀 基本的な使い方

### 1. コード生成
```bash
aider generate --model claude-haiku-4.5
```

- `--model` で使用するモデルを指定（例: `claude-haiku-4.5`）
- ファイル選択画面で生成したいファイルを指定

### 2. コード修正
```bash
aider fix --file hello.py
```

- 指定したファイルのコードを改善します
- 変更内容を確認し、`y` で適用

### 3. コードレビュー
```bash
aider review
```

- 最新の変更を分析し、問題点を指摘
- コメントを追加してフィードバック

### 4. タスク計画
```bash
aider plan
```

- 複雑なタスクを計画するためのモード
- 関連ファイルをメンション（`@file.py`）してコンテキストを追加

---

## 🧠 高度な機能

### 1. カスタムエージェント
```bash
aider /agent backend-expert
```

- リポジトリレベルのカスタムエージェントを呼び出す
- `.github/agents/backend-expert.md` に定義された専門知識を活用

### 2. パーミッション管理
```bash
aider /add-dir /path/to/directory
```

- 信頼できるディレクトリを追加
- 危険なコマンド（`rm`, `chmod`など）は 1 回ずつ許可

### 3. セッション管理
```bash
aider /session
```

- 現在のセッション情報を確認
- `/rename` でセッション名を変更
- `/delegate` で GitHub に送信して PR を生成

---

## 📝 ベストプラクティス

| 項目 | 推奨設定 |
|------|---------|
| **信頼済みフォルダ** | `aider init` で自動設定 |
| **カスタム指示** | `.github/copilot-instructions.md` に記載 |
| **セッション許可** | 信頼できるコマンドはセッション全体許可 |
| **LSP設定** | 言語サーバーをインストール＋設定 |
| **ファイル参照** | 大きなタスクは `@file.py` で関連ファイル追加 |
| **計画立案** | 複雑なタスクは `aider plan` から始める |
| **モード** | `Shift+Tab` で計画/通常/Autopilot 切り替え |

---

## 📚 参考リソース

- [GitHub Copilot CLI ドキュメント](https://docs.github.com/en/copilot/concepts/agents/about-copilot-cli)
- [カスタム指示の追加方法](https://docs.github.com/en/copilot/how-tos/copilot-cli/add-custom-instructions)
- [.env ファイルの設定方法](.env.example)

---

**Last updated:** 2026-04-19  
**Version:** 1.0
