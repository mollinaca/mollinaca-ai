# Ollama の使い方ガイド

> 本ガイドでは、Ollama を使用してローカルで大規模言語モデル（LLM）を実行・管理する方法を説明します。

---

## 📌 はじめに

Ollama は、ローカルマシン上で大規模言語モデル（LLM）を実行・管理するための CLI ツールです。  
GitHub Copilot とは異なり、Ollama はローカルでモデルを実行し、ネットワーク依存を最小限に抑えます。

---

## 🛠️ インストール

### macOS / Linux
```bash
curl -fsSL https://ollama.com/install.sh | sh
```

### Windows
- [公式ダウンロードページ](https://ollama.com/download) から Windows バイナリをダウンロード
- インストール後、`ollama` コマンドで確認
```bash
ollama --version
```

---

## 🧰 セットアップ

### 1. モデルのダウンロード
```bash
ollama pull llama3
```
- `llama3` は Ollama のデフォルトモデル
- 他のモデル（`mistral`, `qwen`, `llama2` など）も利用可能

### 2. 環境変数の設定
```bash
export OLLAMA_HOST=localhost:11434
```
- ローカルでモデルを実行する場合に必要
- `.env` ファイルに保存することも可能です

---

## 🚀 基本的な使い方

### 1. モデルの起動
```bash
ollama run llama3
```
- モデルをローカルで実行
- モデルの出力は標準出力に表示されます

### 2. モデルの実行（非インタラクティブ）
```bash
ollama run llama3 "Hello, world!"
```
- モデルに明示的に入力文を渡す

### 3. モデルの一覧表示
```bash
ollama list
```
- ローカルにインストールされているモデルを確認

### 4. モデルの削除
```bash
ollama rm llama3
```
- モデルを完全に削除

---

## 🧠 高度な機能

### 1. モデルのカスタマイズ
```bash
ollama create my-model --from llama3
```
- `my-model` という名前で `llama3` をベースにしたカスタムモデルを作成

### 2. モデルのアップデート
```bash
ollama pull llama3:latest
```
- モデルを最新バージョンに更新

### 3. モデルのロギング
```bash
ollama run llama3 --log
```
- モデルの出力結果をログファイルに保存

---

## 📝 ベストプラクティス

| 項目 | 推奨設定 |
|------|---------|
| **モデル管理** | モデルのバージョン管理を徹底 |
| **セキュリティ** | ローカルで実行するため、ネットワークリスクを回避 |
| **リソース管理** | モデルのメモリ使用量を監視し、適切にリソースを割り当て |
| **モデル選択** | モデルの用途に応じて `llama3`, `mistral`, `qwen` を選択 |

---

## 📚 参考リソース

- [Ollama 公式ドキュメント](https://ollama.com/docs)
- [モデル一覧](https://ollama.com/models)
- [モデルのカスタマイズ方法](https://ollama.com/docs/models)

---

**Last updated:** 2026-04-19  
**Version:** 1.0
