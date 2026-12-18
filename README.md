# ghostty-herdr-setup

macOS 에서 쓰는 [Ghostty](https://ghostty.org) 터미널과 [herdr](https://herdr.dev) 설정.
Everforest Dark Hard 기반 어두운 테마에 글자색만 밝게 올리고, herdr 패널 조작을 cmd 단축키로 묶었다.

- Ghostty 1.4.0 / herdr 0.9.5 에서 사용 중
- 폰트: [D2Coding](https://github.com/naver/d2codingfont) (한글 코딩 폰트)

## 설치

```bash
brew install --cask ghostty font-d2coding
git clone https://github.com/uniinu1/ghostty-herdr-setup.git
cd ghostty-herdr-setup
./install.sh   # 기존 설정은 *.bak.<날짜> 로 백업됨
```

## Ghostty (`ghostty/config`)

| 항목 | 값 | 설명 |
|---|---|---|
| `theme` | Everforest Dark Hard | Ghostty 내장 테마 |
| `foreground` | `#fffbef` | 본문 글씨를 흰색에 가깝게 (herdr 텍스트 색과 맞춤) |
| `minimum-contrast` | 1.5 | 배경과 비슷한 색 글씨가 묻히지 않게 |
| `font-family` / `font-size` | D2Coding / 14 | |
| 빠른 터미널 | `ctrl+alt+\`` | 어느 앱에서든 화면 위에서 터미널을 내림 (60%) |

### herdr 단축키 (Ghostty 가 herdr prefix `ctrl+b` 를 대신 보냄)

| 단축키 | 동작 |
|---|---|
| `cmd+d` | 세로 분할 |
| `cmd+shift+d` | 가로 분할 |
| `cmd+shift+n` | 새 작업공간 |
| `cmd+j` | goto (작업공간·에이전트로 빠르게 이동) |
| `cmd+alt+←↑↓→` | 패널 사이 이동 |
| `cmd+shift+enter` | 현재 패널 확대/복귀 (zoom) |

## herdr (`herdr/config.toml`)

`terminal` 테마에 색만 덮어썼다. 배경·선택 색을 Everforest 톤으로 맞추고 강조색을 따뜻한 주황(`#d97757`)으로.

| 키 | 색 |
|---|---|
| `panel_bg` | `#1e2326` |
| `text` | `#fffbef` |
| `active_row_bg` | `#2f6f73` |
| `selection_bg` | `#4c5b52` |
| `accent` | `#f2efe6` |
| `yellow` | `#d97757` |
