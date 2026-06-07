#!/bin/bash
# ============================================================
#  スマホ → ローカルPC リモートアクセス 接続情報表示スクリプト
#  ※ このスクリプトは情報表示のみ行います（インストールは手動で実施）
# ============================================================

echo "============================================"
echo "  リモートアクセス 接続情報"
echo "============================================"

# 現在のユーザー名とIPアドレスを表示
CURRENT_USER=$(whoami)
LOCAL_IP=$(hostname -I 2>/dev/null | awk '{print $1}' \
  || ipconfig getifaddr en0 2>/dev/null \
  || echo "取得できませんでした")
TAILSCALE_IP=$(tailscale ip -4 2>/dev/null || echo "Tailscale未インストール")

echo ""
echo "  ユーザー名  : $CURRENT_USER"
echo "  ローカルIP  : $LOCAL_IP"
echo "  Tailscale IP: $TAILSCALE_IP"
echo ""
echo "============================================"
echo "  接続方法"
echo "============================================"
echo ""
echo "【方法1】同じWi-Fi内からSSH"
echo "  ssh ${CURRENT_USER}@${LOCAL_IP}"
echo ""
echo "【方法2】外出先からTailscale経由でSSH"
echo "  ssh ${CURRENT_USER}@${TAILSCALE_IP}"
echo ""
echo "【方法3】ブラウザからClaude Codeを使う"
echo "  スマホブラウザで → https://claude.ai/code"
echo ""
echo "============================================"
echo "  事前セットアップ手順（手動で実施）"
echo "============================================"
echo ""
echo "■ Ubuntu/Debian の場合:"
echo "  sudo apt-get install openssh-server"
echo "  sudo systemctl enable --now ssh"
echo ""
echo "■ macOS の場合:"
echo "  システム設定 → 共有 → リモートログイン をON"
echo ""
echo "■ Tailscale（外出先からのアクセス用）:"
echo "  https://tailscale.com/download から手動でインストール"
echo "  スマホにも同アカウントでインストール"
echo ""
echo "■ スマホ用SSHアプリ:"
echo "  iOS     : Termius または Prompt 5"
echo "  Android : Termius または JuiceSSH"
echo "============================================"
