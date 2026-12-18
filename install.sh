#!/usr/bin/env bash
# Ghostty·herdr 설정을 ~/.config 로 복사한다. 기존 파일은 날짜를 붙여 백업한다.
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
STAMP="$(date +%Y%m%d%H%M%S)"

install_file() {
  local src="$1" dst="$2"
  mkdir -p "$(dirname "$dst")"
  if [ -f "$dst" ]; then
    cp "$dst" "$dst.bak.$STAMP"
    echo "백업: $dst.bak.$STAMP"
  fi
  cp "$src" "$dst"
  echo "설치: $dst"
}

install_file "$HERE/ghostty/config" "$HOME/.config/ghostty/config"
install_file "$HERE/herdr/config.toml" "$HOME/.config/herdr/config.toml"

echo "완료. Ghostty 는 cmd+shift+, 로 설정을 다시 읽고, herdr 는 다시 실행하면 적용된다."
