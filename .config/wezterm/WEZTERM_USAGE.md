# WezTerm 使い方メモ

## 設定ファイル
- メイン設定: `~/.config/wezterm/wezterm.lua`
- キーバインド: `~/.config/wezterm/wezterm/keys.lua`
- この環境のリーダーキー: `Alt-g`（タイムアウト 2000ms）
- Linux ではログインシェル（`$SHELL -l`）で起動

## 起動
```bash
wezterm
```

## 基本操作（この設定）
- コマンドパレット: `Ctrl-Shift-p` または `Ctrl-p`
- 新規タブ: `Ctrl-Shift-t` または `Alt-g` → `t` / `c`
- タブ移動: `Ctrl-Tab` / `Ctrl-Shift-Tab`、`Ctrl-Shift-[` / `Ctrl-Shift-]`、または `Alt-g` → `p` / `n`
- タブ直接移動: `Alt-g` → `1..0`（1〜9 と 10番目）
- ペイン縦分割: `Alt-g` → `-`
- ペイン横分割: `Alt-g` → `\`
- ペイン移動: `Alt-g` → `h` `j` `k` `l`
- ペイン選択UI: `Alt-g` → `s`
- ペイン拡大/縮小トグル: `Alt-g` → `Enter` / `z` / `m`
- ペイン閉じる: `Alt-g` → `d`
- タブ閉じる: `Alt-g` → `Shift-&`
- タブ名変更: `Alt-g` → `,`
- 検索: `Ctrl-Shift-f`
- QuickSelect: `Ctrl-Shift-o`
- ランチャー: `Alt-g` → `Space`

## リサイズ関連
- ペインリサイズモード: `Alt-g` → `r`
- ペインリサイズモード中: `h/j/k/l` または矢印キー、終了は `q` か `Esc`
- フォントサイズモード: `Ctrl-r`
- フォントサイズモード中: `j` 拡大 / `h` 縮小 / `k` リセット、終了は `q` か `Esc`

## 見た目切り替え（この設定）
- 背景不透明度トグル: `Ctrl-Shift-j`
- カラースキーム切り替え: `Ctrl-Shift-Alt-t`
- デフォルトテーマ: `catppuccin-frappe`
- 切替先テーマ: `AyuDark (Gogh)`

## 設定反映
- 設定リロード: `Alt-g` → `Shift-r`
