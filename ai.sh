#!/usr/bin/env bash

# ===== Load Configuration =====
# .env ファイルから環境変数を読み込む
if [ -f ".env" ]; then
    set -a          # 環境変数を全て展開するモードに切り替える
    source .env     # .env ファイルの内容を読み込む
    set +a          # 元のモードに戻す
fi

# ===== GitHub PAT Setup from Bitwarden =====
# この処理により、Copilot CLI から Gist や GitHub API を使用できます

# Bitwarden CLI (bw) がインストールされているか確認
if command -v bw &> /dev/null; then
    # Bitwarden がインストールされている場合の処理
    
    # 1. BW_SESSION が未設定の場合、Bitwarden をアンロックするためにメッセージを表示
    if [ -z "$BW_SESSION" ]; then
        echo "🔐 Bitwarden から秘匿情報を取得します..."
        
        # 2. BW_EMAIL が設定されているか確認し、設定されていなければメッセージを表示
        if [ -z "$BW_EMAIL" ]; then
            echo "ℹ️  BW_EMAIL が .env に設定されていません。"
            echo "    .env ファイルに BW_EMAIL を設定してください。"
            echo "    参考: .env.example"
        else
            echo "ℹ️  Bitwarden アカウント: $BW_EMAIL"
        fi
        
        # 3. Bitwarden マスターパスワードを入力するようユーザーに促す
        echo "ℹ️  Bitwarden マスターパスワードを入力してください："
        
        # bw unlock --raw を実行し、セッションID を取得。結果は bw_output に格納
        bw_output=$(bw unlock --raw 2>&1)
        # bw_exit_code には bw unlock の終了ステータスが格納される
        bw_exit_code=$?
        
        # bw_exit_code が 0 (成功) の場合、BW_SESSION にセッションIDを設定し、成功メッセージを表示
        if [ $bw_exit_code -eq 0 ]; then
            export BW_SESSION="$bw_output"
            echo "✓ Bitwarden アンロック成功"
        # それ以外の場合（失敗）、エラーメッセージを表示してスクリプトを終了
        else
            echo "⚠️  Bitwarden アンロック失敗。スキップします。"
            exit 1
        fi
    fi
    
    # BW_SESSION が設定されている場合、GitHub PAT をロードするためのスクリプトを実行
    if [ -n "$BW_SESSION" ]; then
        if [ -f "/home/mollinaca/.local/bin/load-gh-token.sh" ]; then
            source /home/mollinaca/.local/bin/load-gh-token.sh
        fi
    fi
# Bitwarden CLI がインストールされていない場合、メッセージを表示
else
    echo "⚠️  Bitwarden CLI がインストールされていません。"
    echo "    インストール: npm install -g @bitwarden/cli"
fi

# ===== Copilot CLI Start =====
# Copilot CLI を起動し、claude-haiku-4.5 モデルを使用する
copilot --model claude-haiku-4.5