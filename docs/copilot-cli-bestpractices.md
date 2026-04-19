# GitHub Copilot CLI - ベストプラクティス完全ガイド

> 効率的にCopilot CLIを使うためのすべてを1つの文書にまとめました。

---

## 📋 目次

- [セキュリティとトラスト](#セキュリティとトラスト)
- [カスタム指示設定](#カスタム指示設定)
- [カスタムエージェント設定](#カスタムエージェント設定)
- [言語サーバー（LSP）設定](#言語サーバーlsp設定)
- [パーミッション管理](#パーミッション管理)
- [推奨ワークフロー](#推奨ワークフロー)
- [キーボードショートカット](#キーボードショートカット)
- [セッション管理](#セッション管理)
- [推奨設定](#このリポジトリでの推奨設定)

---

## 🔐 セキュリティとトラスト

### 信頼されたディレクトリ

```bash
copilot
# 初回実行時に以下から選択：
```

| 選択肢 | 説明 | 使い分け |
|--------|------|---------|
| **1. Yes, proceed** | このセッションのみ許可 | 信頼度が低い場合 |
| **2. Yes, and remember this folder** | 今後も自動許可 | ✅ 推奨：自分のプロジェクト |
| **3. No, exit** | 拒否して終了 | 不信なコード |

**ベストプラクティス**
- ローカルマシンの自分のプロジェクト → 「2」を選択
- 不信なコードがあるディレクトリ → 「1」や「3」を選択

---

## 📝 カスタム指示設定

Copilotに対してプロジェクト特有のガイドラインを提供できます。

### リポジトリレベル（全員に共有）

```
.github/copilot-instructions.md  ← 自動認識
```

**例：** コード品質ガイドラインの定義

```markdown
# Copilot Instructions

## コード品質
- すべてのコード変更には簡潔なコメントを追加
- 既存のコード構造に準拠
- テストはフレームワークを統一

## Git規約
- コミットメッセージは英語で統一
- 形式: `<type>: <description>`
```

### パス固有の指示

```
.github/instructions/backend.instructions.md
.github/instructions/frontend.instructions.md
```

**例：** フロントエンド専用指示

```markdown
# Frontend Instructions

- React/TypeScript を使用
- ESLint + Prettier で自動フォーマット
- コンポーネントは functional components で実装
- ファイル構造: `/components`, `/hooks`, `/utils`
```

### ユーザーレベル（個人設定）

```
~/.copilot/copilot-instructions.md
```

全プロジェクト共通のスタイルガイド。個人のマシンにのみ配置。

### 優先順位

```
ユーザーレベル < リポジトリレベル < パス固有 < 明示的な指示
```

---

## 🤖 カスタムエージェント設定

Copilotが複雑なタスクを専門的に処理できます。

### 内蔵エージェント

| エージェント | 用途 | 使うコマンド |
|-------------|------|------------|
| **explore** | コードベース分析・質問応答 | 並列化できる調査 |
| **task** | ビルド・テスト実行 | `npm test` など |
| **general-purpose** | 複雑なマルチステップタスク | 複雑な実装 |
| **code-review** | コードレビュー | `/review` |

### カスタムエージェント定義

**リポジトリレベル** (`.github/agents/`に作成):

```markdown
# .github/agents/backend-expert.md

# Backend Expert Agent

This agent specializes in backend development with Node.js and TypeScript.

## Expertise Areas
- Database schema design
- REST API design patterns
- Performance optimization
- Error handling strategies

## Rules
- Always include comprehensive error handling
- Use async/await (no callbacks)
- Follow REST conventions strictly
- Write unit tests for all functions
```

**使用方法**
```
/agent                          # エージェント選択
Use the backend-expert agent to design the API  # 直接呼び出し
```

---

## 🔧 言語サーバー（LSP）設定

より高精度なコード認識のため、言語サーバーをセットアップします。

### 設定ファイル

```
~/.copilot/lsp-config.json      (ユーザーレベル)
.github/lsp.json                (リポジトリレベル) ← 推奨
```

### TypeScript 例

**ステップ1：LSPサーバーインストール**
```bash
npm install -g typescript-language-server
```

**ステップ2：設定ファイル作成 (`.github/lsp.json`)**
```json
{
  "lspServers": {
    "typescript": {
      "command": "typescript-language-server",
      "args": ["--stdio"],
      "fileExtensions": {
        ".ts": "typescript",
        ".tsx": "typescript"
      }
    }
  }
}
```

**ステップ3：確認**
```
/lsp
```

### その他の言語

```bash
# Python
pip install pylsp-mypy pylsp-black

# Go
go install golang.org/x/tools/gopls@latest

# Rust
rustup component add rust-analyzer
```

---

## 💾 パーミッション管理

Copilotが危険なコマンド実行時に適切に許可を管理します。

### コマンド許可ダイアログ

```
Copilot wants to use: rm -rf ./
```

| 選択肢 | 説明 | 推奨 |
|--------|------|------|
| **1. Yes** | 1回のみ実行 | 不信なコマンド |
| **2. Yes, approve for this session** | セッション中は継続許可 | ✅ 開発効率アップ |
| **3. No** | 拒否 | 必要に応じて |

**ベストプラクティス**
- 信頼できるコマンド（`npm install`, `git`など）→ セッション全体許可
- 危険なコマンド（`rm`, `chmod`など）→ 1回ずつ許可

### ディレクトリアクセス管理

```bash
/add-dir /path/to/directory      # ディレクトリを許可
/list-dirs                        # 許可済みディレクトリ表示
/reset-allowed-tools              # 許可をリセット
```

---

## 🎯 推奨ワークフロー

### 1️⃣ 大規模機能開発

```
/plan                            # 計画立案フェーズ
                                 # ↓ 計画確認・編集（ユーザー）
Shift+Tab                        # 計画モード ↔ 通常モード

@関連ファイル1 @関連ファイル2   # コンテキスト追加
実装指示を自然言語で説明        # 詳細な要件
                                 # ↓ 実装フェーズ
/review                          # 完了後コード確認
```

### 2️⃣ バグ修正

```
@バグファイル
エラーメッセージ or ログ貼り付け  # コンテキスト提供
修正方法の指示                    # どう修正するか
                                  # ↓ 修正実装
/diff                            # 変更確認
```

### 3️⃣ コードレビュー

```
/review
```

最新の変更を分析して問題点を指摘。

### 4️⃣ 複数ファイル修正

```
/plan
複数ファイルにまたがる変更計画
Shift+Tab で計画確認・編集
実装開始
```

### 5️⃣ 並列調査

```
@architecture.md @README.md
このプロジェクトの構造を複数角度から分析して

/tasks  # 複数の並列サブタスクを確認
```

---

## ⌨️ キーボードショートカット

| キー | 機能 | 用途 |
|------|------|------|
| **Shift+Tab** | モード切り替え | 通常/計画/Autopilot |
| **Ctrl+S** | 入力を保持して実行 | 入力を残したまま実行 |
| **Ctrl+C** | キャンセル | タスク停止 |
| **Ctrl+C×2** | 終了 | セッション終了 |
| **Ctrl+L** | 画面クリア | ターミナルクリア |
| **Ctrl+G** | エディタで編集 | `$EDITOR` で詳細入力 |
| **Ctrl+D** | シャットダウン | クリーン終了 |
| **Esc** | キャンセル | 現在の操作中止 |
| **!** | シェルコマンド直実行 | `!git status` など |
| **@** | ファイルメンション | コンテキスト追加 |
| **#** | Issue/PRメンション | GitHub参照 |

---

## 📊 セッション管理

### バックグラウンドタスク

```bash
/tasks                           # 実行中タスク確認
/resume                          # 前セッション再開
copilot --continue               # 最後のセッション再開（シェルから）
/session                         # セッション一覧
/rename                          # セッション名変更
```

### リソース確認

```bash
/context                         # トークン使用量表示
/usage                           # 使用統計表示
```

### セッションの永続化

```
/delegate                        # GitHubに送信してPR生成
/share                           # セッション共有（Gist/HTML）
```

---

## 📁 このリポジトリでの推奨設定

### ✅ 既に完了

```
.github/copilot-instructions.md  ← コミット済み
```

### 🔄 追加推奨

```bash
# カスタムエージェント
mkdir -p .github/agents
echo "# Backend Expert..." > .github/agents/backend-expert.md

# パス固有指示
mkdir -p .github/instructions
echo "# Frontend..." > .github/instructions/frontend.instructions.md

# 言語サーバー設定
echo '{"lspServers": {...}}' > .github/lsp.json
```

### 設定ファイル例

```
.github/
├── copilot-instructions.md          (✓ 完了)
├── lsp.json                          (推奨)
├── agents/
│   ├── backend-expert.md
│   └── frontend-expert.md
└── instructions/
    ├── backend.instructions.md
    └── frontend.instructions.md
```

---

## 📌 チェックリスト

### セットアップ
- [ ] `copilot` インストール完了
- [ ] `.github/copilot-instructions.md` 作成 & コミット
- [ ] 信頼済みディレクトリ登録済み
- [ ] 言語サーバー（LSP）インストール

### 日常使用
- [ ] `@ファイル` でコンテキスト追加する習慣
- [ ] 複雑なタスクは `/plan` から開始
- [ ] `/review` でコード品質チェック
- [ ] セッション許可を効率的に設定

### チーム設定
- [ ] カスタムエージェント定義（チーム共有）
- [ ] パス固有指示作成
- [ ] `copilot-instructions.md` を定期更新

---

## 🚀 まとめ

| 項目 | 推奨設定 |
|------|---------|
| **信頼済みフォルダ** | 「Yes, and remember」で自動許可 |
| **カスタム指示** | `.github/copilot-instructions.md` を必ずコミット |
| **セッション許可** | 信頼できるコマンドは「セッション全体許可」 |
| **LSP設定** | 言語サーバーをインストール＋設定 |
| **ファイル参照** | 大きなタスクは `@` で関連ファイル追加 |
| **計画立案** | 複雑なタスクは `/plan` から始める |
| **モード** | `Shift+Tab` で計画/通常/Autopilot切り替え |

---

## 📚 参考リソース

- [GitHub Copilot CLI 公式ドキュメント](https://docs.github.com/en/copilot/how-tos/use-copilot-agents/use-copilot-cli)
- [カスタム指示の追加方法](https://docs.github.com/en/copilot/how-tos/copilot-cli/add-custom-instructions)
- [Copilot CLI について](https://docs.github.com/en/copilot/concepts/agents/about-copilot-cli)

---

**Last updated:** 2026-04-19  
**Version:** 1.0
