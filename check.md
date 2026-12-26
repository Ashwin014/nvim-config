# Codebase dump: nvim

Generated: 12/26/2026 08:07:45  
Total files: 6

## File tree

```text
.github/
  workflows/
    lint.yml
lazy-lock.json
nvim-pack-lock.json
README.md
selene.toml
stylua.toml
```

## `.github/workflows/lint.yml`

```yaml
name: lint

on:
  push:
    branches: [main, refactor/*]
  pull_request:

jobs:
  stylua:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: JohnnyMorganz/stylua-action@v4
        with:
          token: ${{ secrets.GITHUB_TOKEN }}
          version: latest
          args: --check .
  selene:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: Kampfkarren/selene-action@v1
        with:
          args: .
```

## `lazy-lock.json`

```json
{
  "aerial.nvim": { "branch": "master", "commit": "2f9fb98946b915c327e6d918508af53d59d9952a" },
  "autohotkey.vim": { "branch": "master", "commit": "59ab8e46f7e0d58619615aa1fcb313d9df4dda5c" },
  "blink.cmp": { "branch": "main", "commit": "78336bc89ee5365633bcf754d93df01678b5c08f" },
  "blink.lib": { "branch": "main", "commit": "e53ebc7dbb1794c97788c85c7c6100c0403ff586" },
  "conform.nvim": { "branch": "master", "commit": "d016443b1275c990cb7b278777e1129ee403191f" },
  "crease.nvim": { "branch": "main", "commit": "3db5f66653c18d1c1d584093fa87ddeb952f3451" },
  "ember": { "branch": "main", "commit": "9e96ec4690bf61be7e21fa0a676539c0b6de5526" },
  "friendly-snippets": { "branch": "main", "commit": "7a1c9f7897a4eb078b157a04c7af81e5869215b1" },
  "gitsigns.nvim": { "branch": "main", "commit": "af9d944f1975414b5642cc189fb80af65f04d547" },
  "grug-far.nvim": { "branch": "main", "commit": "a3491e3ddae72013a10dd8bd6bdc8c026222da41" },
  "gruvbox.nvim": { "branch": "main", "commit": "48262cda6a8a921b159c8ec3e21b48ccd870b7b2" },
  "harpoon": { "branch": "harpoon2", "commit": "87b1a3506211538f460786c23f98ec63ad9af4e5" },
  "hop.nvim": { "branch": "master", "commit": "6e83486f351066e38c3ae9daad2a4f01dfb262ad" },
  "indent-blankline.nvim": { "branch": "master", "commit": "241f445e6b6e71880a5c535d450e36d9e85c9f61" },
  "lazy.nvim": { "branch": "main", "commit": "306a05526ada86a7b30af95c5cc81ffba93fef97" },
  "lualine.nvim": { "branch": "master", "commit": "221ce6b2d999187044529f49da6554a92f740a96" },
  "markdown-preview.nvim": { "branch": "master", "commit": "a923f5fc5ba36a3b17e289dc35dc17f66d0548ee" },
  "mason-lspconfig.nvim": { "branch": "main", "commit": "761d376b5fbe6b21f659432ffadc1205c660176c" },
  "mason-tool-installer.nvim": { "branch": "main", "commit": "443f1ef8b5e6bf47045cb2217b6f748a223cf7dc" },
  "mason.nvim": { "branch": "main", "commit": "2a6940af80375532e5e9e7c1f2fc6319a1b7a69d" },
  "mellifluous.nvim": { "branch": "main", "commit": "ec0575bdb63594c5e7fba6eb9607b009aa1fb74e" },
  "nvim-autopairs": { "branch": "master", "commit": "f44225babc62e66ab77e4a9ab3af5223cbe518e4" },
  "nvim-dap": { "branch": "master", "commit": "844fb68fb8716fb85e68e133668f4f195ac7aa5f" },
  "nvim-dap-python": { "branch": "master", "commit": "1808458eba2b18f178f990e01376941a42c7f93b" },
  "nvim-dap-ui": { "branch": "master", "commit": "cc9dd33aade7f20bae414d0cba163bc60d4d4b43" },
  "nvim-lspconfig": { "branch": "master", "commit": "69e09c3172550c5c345ebdde6e57e9967733c0d9" },
  "nvim-nio": { "branch": "master", "commit": "edcc181a875301dd21840189aa2f2f9ad69fc172" },
  "nvim-surround": { "branch": "main", "commit": "8b47db616ef658b8fc27e61db2896aa2f40134de" },
  "nvim-treesitter": { "branch": "main", "commit": "0ea9b65612c28ea189430686c57c37df9b0b9551" },
  "nvim-treesitter-context": { "branch": "master", "commit": "31ec3ecf0e9b3b62d6e725e4aeba5c4d19699800" },
  "nvim-web-devicons": { "branch": "master", "commit": "a4ae0b8c865d28e45eb364168ec0548cc54ab82b" },
  "obsidian.nvim": { "branch": "main", "commit": "15af492b64f4677959fe95008f1d5b782fe1f86a" },
  "oil.nvim": { "branch": "master", "commit": "4111fbea7a68b1f64527f3e531f78be895b286ee" },
  "onedark.nvim": { "branch": "master", "commit": "b011f0eb58f2ffb2d84dc10017e28f3adf6db5a3" },
  "persistence.nvim": { "branch": "main", "commit": "b20b2a7887bd39c1a356980b45e03250f3dce49c" },
  "plenary.nvim": { "branch": "master", "commit": "74b06c6c75e4eeb3108ec01852001636d85a932b" },
  "render-markdown.nvim": { "branch": "main", "commit": "d0eec75532054052517b493f70d9e804fb40a35c" },
  "snacks.nvim": { "branch": "main", "commit": "c3c86b1f7bd0b5da81f04d6a36b137ae50f2f44e" },
  "soviet.nvim": { "branch": "main", "commit": "6dd84e174d0104f22adbdc62eb5fbd6c7684ad8d" },
  "telescope.nvim": { "branch": "master", "commit": "1e1bab730218eaf97fce743be3f56e51075928ac" },
  "treesj": { "branch": "main", "commit": "9f349ba62c524f065d6f43254d731ddf8319b9bf" },
  "trouble.nvim": { "branch": "main", "commit": "2013559c707ee997a205b29fb21cdde058bb9ad7" },
  "vscode.nvim": { "branch": "main", "commit": "a2aee499c7276228956eee6313b60639ea37a741" },
  "which-key.nvim": { "branch": "main", "commit": "3aab2147e74890957785941f0c1ad87d0a44c15a" },
  "zed.nvim": { "branch": "main", "commit": "6f5e43ec71252b1fd3fbb5ee157e77e63585deae" }
}
```

## `nvim-pack-lock.json`

```json
{
  "plugins": {
    "aerial.nvim": {
      "rev": "28fe6e822ae344544c379d60fcb13c9519a1f08a",
      "src": "https://github.com/stevearc/aerial.nvim"
    },
    "auto-save.nvim": {
      "rev": "979b6c82f60cfa80f4cf437d77446d0ded0addf0",
      "src": "https://github.com/pocco81/auto-save.nvim"
    },
    "autohotkey.vim": {
      "rev": "59ab8e46f7e0d58619615aa1fcb313d9df4dda5c",
      "src": "https://github.com/mmikeww/autohotkey.vim"
    },
    "blink.cmp": {
      "rev": "78336bc89ee5365633bcf754d93df01678b5c08f",
      "src": "https://github.com/saghen/blink.cmp",
      "version": "1.0.0 - 2.0.0"
    },
    "blueberry-peach.nvim": {
      "rev": "cdd699789799258f82a377cd2f2a29a917f0702f",
      "src": "https://github.com/schemar/blueberry-peach.nvim"
    },
    "bufferline.nvim": {
      "rev": "655133c3b4c3e5e05ec549b9f8cc2894ac6f51b3",
      "src": "https://github.com/akinsho/bufferline.nvim",
      "version": "'*'"
    },
    "conform.nvim": {
      "rev": "016802de402556da54c36bd7359b441266b01cdd",
      "src": "https://github.com/stevearc/conform.nvim"
    },
    "deadcolumn.nvim": {
      "rev": "92c86f10bfba2717ca2280e2e759b047135d5288",
      "src": "https://github.com/Bekaboo/deadcolumn.nvim"
    },
    "ember": {
      "rev": "6f8ca3d0f228fbd61e5aeeb5c68343c410720873",
      "src": "https://github.com/ember-theme/nvim"
    },
    "everforest-nvim": {
      "rev": "a0e9edc57379e8feafc6ba207c26dbb12fc1b6d8",
      "src": "https://github.com/neanias/everforest-nvim"
    },
    "flash.nvim": {
      "rev": "5f0f270fdc7c5b0c21d903ee85b9cb06f2ac636a",
      "src": "https://github.com/folke/flash.nvim"
    },
    "friendly-snippets": {
      "rev": "b4d01b0fdf3c9a549961c2f9ffe8dc09be166219",
      "src": "https://github.com/rafamadriz/friendly-snippets"
    },
    "gitsigns.nvim": {
      "rev": "8d79f2410c76e62b92e51c28c82e28c1c5a3daeb",
      "src": "https://github.com/lewis6991/gitsigns.nvim"
    },
    "goto-preview": {
      "rev": "d2d6923c9b9e0e43f0b9b566f261a8b1ae016540",
      "src": "https://github.com/rmagatti/goto-preview"
    },
    "grug-far.nvim": {
      "rev": "11595bf747edc270bce2069d1020502ad4ae56cf",
      "src": "https://github.com/MagicDuck/grug-far.nvim"
    },
    "gruvbox.nvim": {
      "rev": "154eb5ff5b96d0641307113fa385eaf0d36d9796",
      "src": "https://github.com/ellisonleao/gruvbox.nvim"
    },
    "harpoon": {
      "rev": "87b1a3506211538f460786c23f98ec63ad9af4e5",
      "src": "https://github.com/ThePrimeagen/harpoon",
      "version": "'harpoon2'"
    },
    "hop.nvim": {
      "rev": "6e83486f351066e38c3ae9daad2a4f01dfb262ad",
      "src": "https://github.com/smoka7/hop.nvim"
    },
    "indent-blankline.nvim": {
      "rev": "f1e186e44d3b7f9ae918008e2c28ce37c6023d2d",
      "src": "https://github.com/lukas-reineke/indent-blankline.nvim"
    },
    "lua-utils.nvim": {
      "rev": "e565749421f4bbb5d2e85e37c3cef9d56553d8bd",
      "src": "https://github.com/nvim-neorg/lua-utils.nvim"
    },
    "lualine.nvim": {
      "rev": "221ce6b2d999187044529f49da6554a92f740a96",
      "src": "https://github.com/nvim-lualine/lualine.nvim"
    },
    "lush.nvim": {
      "rev": "9c60ec2279d62487d942ce095e49006af28eed6e",
      "src": "https://github.com/rktjmp/lush.nvim"
    },
    "markdown-preview.nvim": {
      "rev": "a923f5fc5ba36a3b17e289dc35dc17f66d0548ee",
      "src": "https://github.com/iamcco/markdown-preview.nvim"
    },
    "mason-lspconfig.nvim": {
      "rev": "49b16d699f9ca83184330c6eb886737a27f23bdd",
      "src": "https://github.com/mason-org/mason-lspconfig.nvim"
    },
    "mason-tool-installer.nvim": {
      "rev": "443f1ef8b5e6bf47045cb2217b6f748a223cf7dc",
      "src": "https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim"
    },
    "mason.nvim": {
      "rev": "2a6940af80375532e5e9e7c1f2fc6319a1b7a69d",
      "src": "https://github.com/mason-org/mason.nvim"
    },
    "mini.icons": {
      "rev": "98faae31e9be1cc054ae63485e58ceb185efcad0",
      "src": "https://github.com/nvim-mini/mini.icons"
    },
    "mini.statusline": {
      "rev": "127997ebef7ef632161203b960c5ef9d158f4810",
      "src": "https://github.com/nvim-mini/mini.statusline"
    },
    "neo-tree.nvim": {
      "rev": "f3f3bf73414e400cf9fc13fda50f00404a8f8ab1",
      "src": "https://github.com/nvim-neo-tree/neo-tree.nvim",
      "version": "3.0.0 - 4.0.0"
    },
    "neorg": {
      "rev": "6fda795b0108c92840fd32db6d5dd54e7f997fa8",
      "src": "https://github.com/nvim-neorg/neorg"
    },
    "no-neck-pain.nvim": {
      "rev": "55f69b7ff536303dcd37460d7cbced9691b3f0a2",
      "src": "https://github.com/shortcuts/no-neck-pain.nvim"
    },
    "noice.nvim": {
      "rev": "7bfd942445fb63089b59f97ca487d605e715f155",
      "src": "https://github.com/folke/noice.nvim"
    },
    "nui.nvim": {
      "rev": "10fc361835c856ba4233ef5ea135b919bf3dce97",
      "src": "https://github.com/MunifTanjim/nui.nvim"
    },
    "nvim": {
      "rev": "6f8ca3d0f228fbd61e5aeeb5c68343c410720873",
      "src": "https://github.com/ember-theme/nvim"
    },
    "nvim-autopairs": {
      "rev": "430522f95fe4fb7c511ec64f8c1a90cc6a66c05c",
      "src": "https://github.com/windwp/nvim-autopairs"
    },
    "nvim-colorizer.lua": {
      "rev": "72a05f62c52241bc7441c820eb53946f92b2e6a4",
      "src": "https://github.com/catgoose/nvim-colorizer.lua"
    },
    "nvim-dap": {
      "rev": "cfa2d58f4537aca6ca83e2de1a0d9f1491121264",
      "src": "https://github.com/mfussenegger/nvim-dap"
    },
    "nvim-dap-python": {
      "rev": "1808458eba2b18f178f990e01376941a42c7f93b",
      "src": "https://github.com/mfussenegger/nvim-dap-python"
    },
    "nvim-dap-ui": {
      "rev": "cc9dd33aade7f20bae414d0cba163bc60d4d4b43",
      "src": "https://github.com/rcarriga/nvim-dap-ui"
    },
    "nvim-lspconfig": {
      "rev": "43ed3797b266e1ee8d222e491379ad471c9d3146",
      "src": "https://github.com/neovim/nvim-lspconfig"
    },
    "nvim-nio": {
      "rev": "edcc181a875301dd21840189aa2f2f9ad69fc172",
      "src": "https://github.com/nvim-neotest/nvim-nio"
    },
    "nvim-surround": {
      "rev": "8b47db616ef658b8fc27e61db2896aa2f40134de",
      "src": "https://github.com/kylechui/nvim-surround"
    },
    "nvim-tree.lua": {
      "rev": "478c69c0fe253caea88de9c5e138bfa77395a59a",
      "src": "https://github.com/nvim-tree/nvim-tree.lua"
    },
    "nvim-treesitter": {
      "rev": "c9f9ed6c1892f629ea399f4ee7905f2686fa13f2",
      "src": "https://github.com/nvim-treesitter/nvim-treesitter",
      "version": "'main'"
    },
    "nvim-treesitter-context": {
      "rev": "f3061339b8eaf9fda873600bc425b8d2d8502533",
      "src": "https://github.com/nvim-treesitter/nvim-treesitter-context"
    },
    "nvim-web-devicons": {
      "rev": "914decffe650296c87312c53b7933ecb86718499",
      "src": "https://github.com/nvim-tree/nvim-web-devicons"
    },
    "obsidian.nvim": {
      "rev": "7a2b7caf41de196de66f27c1969d0d429810621a",
      "src": "https://github.com/obsidian-nvim/obsidian.nvim",
      "version": ">=0.0.0"
    },
    "oil.nvim": {
      "rev": "b73018b75affd13fa38e2fc94ef753b465f770d7",
      "src": "https://github.com/stevearc/oil.nvim"
    },
    "onedark.nvim": {
      "rev": "df4792accde9db0043121f32628bcf8e645d9aea",
      "src": "https://github.com/navarasu/onedark.nvim"
    },
    "onedarkpro.nvim": {
      "rev": "24c806cb85c1f84d9faaff457cf7aa87c685a070",
      "src": "https://github.com/olimorris/onedarkpro.nvim"
    },
    "oxide": {
      "rev": "838760c820821cce6a79706430883439c80dad4c",
      "src": "https://github.com/oxidescheme/nvim"
    },
    "pathlib.nvim": {
      "rev": "a0d3dbbe00ce6a546426b1aed3838a82fe6bfc42",
      "src": "https://github.com/pysan3/pathlib.nvim"
    },
    "plenary.nvim": {
      "rev": "74b06c6c75e4eeb3108ec01852001636d85a932b",
      "src": "https://github.com/nvim-lua/plenary.nvim"
    },
    "rainbow-delimiters.nvim": {
      "rev": "b55decda611755171bc5bf8f4c99603a75de4b41",
      "src": "https://github.com/HiPhish/rainbow-delimiters.nvim"
    },
    "render-markdown.nvim": {
      "rev": "640a3ec6d538bad17c328be373c7cad0293d9589",
      "src": "https://github.com/MeanderingProgrammer/render-markdown.nvim"
    },
    "rose-pine": {
      "rev": "ff483051a47e27d84bdef47703538df1ed9f4a47",
      "src": "https://github.com/rose-pine/neovim"
    },
    "sanzo.nvim": {
      "rev": "47b46a5b446f24b6c698ac994f6303c515d0732b",
      "src": "https://codeberg.org/navahas/sanzo.nvim"
    },
    "smear-cursor.nvim": {
      "rev": "f6cb57c342268177f719acc3968b9d8de3ecc969",
      "src": "https://github.com/sphamba/smear-cursor.nvim"
    },
    "snacks.nvim": {
      "rev": "882c996cf28183f4d63640de0b4c02ec886d01f2",
      "src": "https://github.com/folke/snacks.nvim"
    },
    "soviet.nvim": {
      "rev": "6dd84e174d0104f22adbdc62eb5fbd6c7684ad8d",
      "src": "https://github.com/rezniqov/soviet.nvim"
    },
    "suannhai.nvim": {
      "rev": "378aaf55ef667ac3ff1d013f5bb0ecf75d8aa1b1",
      "src": "https://github.com/WeiTing1991/suannhai.nvim"
    },
    "telescope.nvim": {
      "rev": "427b576c16792edad01a92b89721d923c19ad60f",
      "src": "https://github.com/nvim-telescope/telescope.nvim"
    },
    "tender.vim": {
      "rev": "b66dc330aff998dff9d44459d84bc1c5f4304fcc",
      "src": "https://github.com/jacoborus/tender.vim"
    },
    "tokyonight.nvim": {
      "rev": "cdc07ac78467a233fd62c493de29a17e0cf2b2b6",
      "src": "https://github.com/folke/tokyonight.nvim.git"
    },
    "treesj": {
      "rev": "9f349ba62c524f065d6f43254d731ddf8319b9bf",
      "src": "https://github.com/Wansmer/treesj"
    },
    "vim-visual-multi": {
      "rev": "a6975e7c1ee157615bbc80fc25e4392f71c344d4",
      "src": "https://github.com/mg979/vim-visual-multi"
    },
    "vscode.nvim": {
      "rev": "6439ed89d0e10193f07e92268a321d7c6f6e93ee",
      "src": "https://github.com/Mofiqul/vscode.nvim"
    },
    "which-key.nvim": {
      "rev": "3aab2147e74890957785941f0c1ad87d0a44c15a",
      "src": "https://github.com/folke/which-key.nvim"
    }
  }
}
```

## `README.md`

```markdown
# Neovim Config

Directory structure:

- `init.lua` — bootstrap: sets leader, requires core, then lazy.nvim.
- `lua/core/` — options, keymaps, autocmds (general), map helper.
- `lua/plugins/` — lazy.nvim plugin specs by category (ui, editor, lsp, treesitter, git, notes, tools).
- `lua/config/` — per-plugin setup modules.

## Adding a plugin

1. Add spec to the appropriate `lua/plugins/<category>.lua`.
2. Add setup in `lua/config/<name>.lua` and wire via `config = function() require("config.<name>").setup() end` (or current side-effect style).
```

## `selene.toml`

```toml
std = "lua51+vim"
max_line_length = 120
```

## `stylua.toml`

```toml
column_width = 120
line_endings = "Unix"
indent_type = "Tabs"
indent_width = 4
quote_style = "AutoPreferDouble"
call_parentheses = "Always"
collapse_simple_statement = "Never"
```
