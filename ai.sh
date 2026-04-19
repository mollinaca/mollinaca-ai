#!/usr/bin/env bash

# ===== Load Configuration =====
if [ -f ".env" ]; then
    set -a
    source .env
    set +a
fi

# ===== GitHub PAT Setup from Bitwarden =====
# この処理により、Copilot CLI から Gist や GitHub API を使用できます

if command -v bw &> /dev/null; then
    # Bitwarden がインストールされている場合
    
    # 1. BW_SESSION が未設定の場合、ユーザーに Bitwarden アンロックを促す
    if [ -z "$BW_SESSION" ]; then
        echo "🔐 Bitwarden から秘匿情報を取得します..."
        
        # メールアドレスの確認
        if [ -z "$BW_EMAIL" ]; then
            echo "ℹ️  BW_EMAIL が .env に設定されていません。"
            echo "    .env ファイルに BW_EMAIL を設定してください。"
            echo "    参考: .env.example"
        else
            echo "ℹ️  Bitwarden アカウント: $BW_EMAIL"
        fi
        
        echo "ℹ️  Bitwarden マスターパスワードを入力してください："
        
        # bw unlock を実行（ユーザーがパスワードを入力）
        # --raw フラグで、セッションID だけを出力
        bw_output=$(bw unlock --raw 2>&1)
        bw_exit_code=$?
        
        if [ $bw_exit_code -eq 0 ]; then
            export BW_SESSION="$bw_output"
            echo "✓ Bitwarden アンロック成功"
        else
            echo "⚠️  Bitwarden アンロック失敗。スキップします。"
            exit 1
        fi
    fi
    
    # 2. BW_SESSION が設定されている場合、PAT をロード
    if [ -n "$BW_SESSION" ]; then
        if [ -f "/home/mollinaca/.local/bin/load-gh-token.sh" ]; then
            source /home/mollinaca/.local/bin/load-gh-token.sh
        fi
    fi
else
    echo "⚠️  Bitwarden CLI がインストールされていません。"
    echo "    インストール: npm install -g @bitwarden/cli"
fi

# ===== Copilot CLI Start =====
copilot --model claude-haiku-4.5
