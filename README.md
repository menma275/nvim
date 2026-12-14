# Neovim Configuration

LazyVim ベースの Neovim 設定です。

## ディレクトリ構成

```text
~/.config/nvim/
├── init.lua
├── lazy-lock.json
├── lazyvim.json
├── stylua.toml
└── lua/
    ├── config/
    │   ├── autocmds.lua   -- ユーザー固有の autocmd
    │   ├── keymaps.lua    -- ユーザー固有のキーマップ
    │   ├── lazy.lua       -- lazy.nvim ブートストラップと spec インポート
    │   └── options.lua    -- グローバルオプション
    ├── util/
    │   └── emojis.lua     -- ダッシュボード用データなどの補助モジュール
    └── plugins/
        ├── colorscheme.lua -- カラースキーム設定
        ├── editor.lua      -- エディタ機能（neo-tree など）
        ├── lsp.lua         -- LSP・診断の共通設定
        ├── ui.lua          -- UI 系プラグイン（snacks, noice など）
        └── lang/           -- 言語別の追加カスタマイズ
            ├── flutter.lua
            ├── markdown.lua
            └── tidal.lua
```

## 設計方針と規約

### LazyVim Extras の一元管理

- LazyVim 公式の extra はすべて `lazyvim.json`（`:LazyExtras`）で管理する
- `lua/config/lazy.lua` に extra の `import` を直書きしない
- `inc-rename` や主要言語サポートなど、公式 extra が存在する機能は手動設定ではなく extra を優先する

### プラグイン設定の上書きルール

- LazyVim 本体が管理しているプラグイン（`snacks.nvim`, `noice.nvim`, `nvim-lspconfig`, `neo-tree.nvim` など）をカスタマイズするときは `config` ではなく `opts` または `opts = function(_, opts)` を使う
- `config = function() ... end` を直接上書きすると、LazyVim 標準のデフォルト設定や連携フックがすべて無効化されるため避ける
- プラグインの遅延ロード指定（`ft`, `cmd`, `keys`, `event`）と `lazy = false` を同時に書かない
- Vimscript プラグインで読み込み時に参照されるグローバル変数（`vim.g.*`）は `config` ではなく `init` で設定する

### LSP と言語別設定の分離

- LSP や `vim.diagnostic.config()` の設定は `lua/plugins/lsp.lua` の `nvim-lspconfig` spec 内に記述する（LazyVim は `lua/config/lsp.lua` を自動読み込みしない）
- 言語固有のプラグイン設定は `lua/plugins/lang/<lang>.lua` に分離する
- `flutter-tools.nvim` のように LSP サーバーを自前管理するプラグインを使う場合は、`nvim-lspconfig` 側で該当サーバーを `enabled = false` にして二重起動を防ぐ
- Treesitter のハイライトを別ファイルタイプに流用する場合は、`filetype` を上書きせず `vim.treesitter.language.register("<parser>", "<ft>")` を使う

### config 配下の記述ルール

- `options.lua`: `local opt = vim.opt` に統一し、ウィンドウローカル代入（`vim.wo.*`）や存在しないグローバル変数は使わない
- `autocmds.lua`: 必ず `user_` プレフィックス付きの `augroup`（`clear = true`）を作成し、バッファ操作には `0` ではなく `event.buf` を使う。LazyVim 標準やグローバル設定と重複する autocmd は置かない
- `keymaps.lua`: LazyVim 標準キーマップと競合するマッピングは追加しない。すべてのマッピングに `desc` を付け、コマンド呼び出しは `:...<CR>` ではなく `<cmd>...<cr>` を使用する

### クリーンな状態の維持

- 試用後に使わなくなったプラグイン設定やコメントアウト残骸はファイルに残さず削除する（履歴は Git に任せる）
- アイコンは LazyVim 標準の `mini.icons` が `nvim-web-devicons` をモック提供するため、`nvim-web-devicons` は個別に追加しない
- プラグインを削除・移行した後は `:Lazy clean` を実行し、不要なローカルプラグインと `lazy-lock.json` を整理する

## 今後の拡張手順

### 新しい言語サポートを追加する場合

1. `:LazyExtras` を開き、対応する `lang.*` extra があれば有効化する（`lazyvim.json` に反映される）
2. extra だけで足りない設定や追加プラグインがある場合のみ、`lua/plugins/lang/<lang>.lua` を新規作成する

### 汎用プラグインを追加・調整する場合

- UI 系（ダッシュボード、通知、コマンドライン、ステータスラインなど）: `lua/plugins/ui.lua`
- エディタ操作系（ファイラー、検索、移動、Git など）: `lua/plugins/editor.lua`
- LSP・補完・フォーマット共通設定: `lua/plugins/lsp.lua`
- カラースキーム: `lua/plugins/colorscheme.lua`
- 大きな静的データや共通ヘルパー関数: `lua/util/` 配下に切り出し、`require("util.<name>")` で読み込む

## 主要キーマップメモ

ユーザー定義

- Insert モード終了: `jk`

LazyVim 標準（競合解消のため標準に統一した操作）

- バッファ削除: `<leader>bd`
- ウィンドウ分割（縦 / 横）: `<leader>|` / `<leader>-`（または `<C-w>v` / `<C-w>s`）
- ウィンドウ均等化 / 閉じる: `<C-w>=` / `<leader>wd`（または `<C-w>c`）
- 診断フロート表示: `<leader>cd`
- LSP シンボル一括リネーム（inc-rename）: `<leader>cr`
- Typst プレビュー切替: `<leader>cp`
