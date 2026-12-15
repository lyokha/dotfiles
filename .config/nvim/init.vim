" vim: set fdm=marker fdl=0:

" ---- Fallback to Vim's configuration {{{1
" ----
let g:FallbackToVim = 0

if g:FallbackToVim
    set runtimepath^=~/.vim runtimepath+=~/.vim/after
    let &packpath=&runtimepath
    source ~/.vimrc
    finish
endif
" }}}


" ---- Plugins {{{1
" ----
let g:plug_home = stdpath('data').'/plugged'

if has('nvim-0.12')
    let g:ts_ensure_installed_ft =
                \ ['c', 'cmake', 'cpp', 'css', 'doxygen', 'go', 'gomod',
                \  'haskell', 'html', 'javascript', 'json', 'lua', 'make',
                \  'markdown', 'nginx', 'perl', 'python', 'query', 'r',
                \  'regex', 'rst', 'rust', 'sh', 'tex', 'toml', 'vim',
                \  'vimdoc', 'xml', 'yaml']
endif

call plug#begin()
Plug 'ryanoasis/vim-devicons'
Plug 'kyazdani42/nvim-web-devicons'
Plug 'sainnhe/gruvbox-material'
Plug 'fladson/vim-kitty'
Plug 'neovim/nvim-lspconfig'
Plug 'hrsh7th/cmp-nvim-lsp'
Plug 'hrsh7th/cmp-buffer'
Plug 'hrsh7th/cmp-path'
Plug 'hrsh7th/nvim-cmp'
Plug 'kevinhwang91/promise-async'
Plug 'kevinhwang91/nvim-ufo'
Plug 'kevinhwang91/nvim-bqf'
Plug 'ludovicchabant/vim-gutentags'
Plug 'cohama/lexima.vim'
Plug 'machakann/vim-sandwich'
Plug 'kshenoy/vim-signature'
Plug 'honza/vim-snippets'
Plug 'SirVer/ultisnips'
Plug 'quangnguyen30192/cmp-nvim-ultisnips'
if has('nvim-0.12')
Plug 'nvim-treesitter/nvim-treesitter',
            \ { 'do': { -> init#ts_update() }, 'branch': 'main' }
else
Plug 'nvim-treesitter/nvim-treesitter',
            \ { 'do': { -> init#ts_update('old') }, 'branch': 'master' }
endif
Plug 'hedyhli/outline.nvim'
Plug 'epheien/outline-treesitter-provider.nvim'
Plug 'epheien/outline-ctags-provider.nvim'
Plug 'RRethy/vim-illuminate'
Plug 'onsails/lspkind-nvim'
Plug 'lyokha/nvim-treesitter-context'
Plug 'haringsrob/nvim_context_vt'
Plug 'folke/snacks.nvim'
Plug 'nvim-tree/nvim-tree.lua'
Plug 'mbbill/undotree'
Plug 'preservim/tagbar'
Plug 'preservim/nerdcommenter'
Plug 'JoosepAlviste/nvim-ts-context-commentstring'
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'
Plug 'nvim-lua/plenary.nvim'
Plug 'nvim-telescope/telescope.nvim'
Plug 'nvim-telescope/telescope-file-browser.nvim'
Plug 'tpope/vim-fugitive'
Plug 'junegunn/gv.vim'
Plug 'lewis6991/gitsigns.nvim'
Plug 'rhysd/git-messenger.vim'
Plug 'rhysd/committia.vim'
Plug 'inkarkat/vim-ingo-library'
Plug 'inkarkat/vim-mark'
Plug 'karb94/neoscroll.nvim'
Plug 'danilamihailov/beacon.nvim', { 'commit': 'a786c9a' }
Plug 'lervag/vimtex'
Plug 'vim-pandoc/vim-pandoc'
Plug 'vim-pandoc/vim-pandoc-syntax'
Plug 'vim-pandoc/vim-pandoc-after'
Plug 'dpelle/vim-LanguageTool'
Plug 'mechatroner/rainbow_csv'
Plug 'derekwyatt/vim-fswitch'
Plug 'dhruvasagar/vim-table-mode'
Plug 'neovimhaskell/haskell-vim'
Plug 'vmchale/dhall-vim'
Plug 'chr4/nginx.vim'
Plug 'terrastruct/d2-vim'
Plug 'lyokha/vim-xkbswitch'
Plug 'lyokha/vim-publish-helper'
Plug 'lyokha/vim-right-align'
Plug 'lyokha/vim-prev-indent'
call plug#end()
" }}}


" ---- Colorscheme {{{1
" ----
set termguicolors

" seamless FloatBorder around NormalFloat for gruvbox-material colorscheme
autocmd ColorScheme *
            \ highlight FloatBorder
            \     cterm=NONE ctermfg=186 ctermbg=237
            \     gui=NONE guifg=#d7d787 guibg=#45403d |
            \ highlight BqfPreviewBorder
            \     cterm=NONE ctermfg=186 ctermbg=NONE
            \     gui=NONE guifg=#d7d787 guibg=NONE

let g:gruvbox_material_transparent_background = 1
let g:gruvbox_material_enable_bold = 0
let g:gruvbox_material_enable_italic = 1

colorscheme gruvbox-material

let g:CustomTSHighlights = 1

if g:CustomTSHighlights
    highlight TSFunction
                \ cterm=NONE ctermfg=186 ctermbg=NONE
                \ gui=NONE guifg=#c1d173 guibg=NONE
    highlight link TSFunctionCall TSFunction
    highlight TSVariable
                \ cterm=NONE ctermfg=49 ctermbg=NONE
                \ gui=NONE guifg=#00ee9e guibg=NONE
    highlight link TSParameter TSVariable
    highlight TSConstant
                \ cterm=NONE ctermfg=49 ctermbg=NONE
                \ gui=italic guifg=#00ee9e guibg=NONE
    highlight TSProperty
                \ cterm=NONE ctermfg=42 ctermbg=NONE
                \ gui=NONE guifg=#09d08d guibg=NONE
    highlight link TSField TSProperty
    highlight link @constructor.haskell TSProperty
    highlight link @keyword.quote.haskell haskellTH
endif

let g:CustomFoldedHighlights = 1

if g:CustomFoldedHighlights
    highlight Folded
                \ cterm=NONE ctermfg=NONE ctermbg=236
                \ gui=NONE guifg=NONE guibg=#332f2d
endif

highlight FoldAnno
            \ cterm=NONE ctermfg=29 ctermbg=NONE
            \ gui=NONE guifg=#3d8a70 guibg=NONE

let g:CustomMatchParenHighlight = 1

if g:CustomMatchParenHighlight
    highlight MatchParen
                \ cterm=bold ctermfg=122 ctermbg=NONE
                \ gui=bold guifg=#99ffcc guibg=NONE
endif
" }}}


" ---- Miscellaneous basic customizations {{{1
" ----
set nocompatible

set ruler
set showcmd

" let g:StaticTitleIcon = ""

" note that setting title causes glitches in terminals using ncurses 6.3,
" see https://github.com/neovim/neovim/issues/18573
let s:TitleString = '%{init#get_title_text()}%{%init#get_title_modified()%}'
set title
let &titlestring = s:TitleString
set titlelen=0
" force redrawing title on FileType events
autocmd FileType * let &titlestring = s:TitleString

" always show statusline
set laststatus=2

set expandtab
set tabstop=8
set softtabstop=4
set smarttab
set shiftwidth=4
set shiftround
set nojoinspaces
set cindent
set scrolloff=0
set cinoptions=:0(0+2s
set completeopt=menu
set foldcolumn=0
set foldlevelstart=99
set listchars=tab:󰅂\ ,trail:·,nbsp:⍽
set list

set mouse=a
set hlsearch
set noincsearch
set wrapscan

" make vertical split open on the right
set splitright

if has('nvim-0.11')
    set winborder=
    " let g:_ts_force_sync_parsing = 1
endif

if has('nvim-0.12')
  lua require('vim._core.ui2').enable()
endif

let mapleader = ','
let g:netrw_winsize = 25
" }}}


" ---- System clipboard copy and paste {{{1
" ----
if !empty($DISPLAY) && executable('xclip')
    let g:clipboard = { 'name': 'xclip-preferred',
                      \ 'copy':
                      \     {'*': 'xclip -selection primary -r -quiet -i',
                      \      '+': 'xclip -selection clipboard -r -quiet -i'},
                      \ 'paste':
                      \     {'*': 'xclip -selection primary -o',
                      \      '+': 'xclip -selection clipboard -o'},
                      \ 'cache_enabled': 1 }
endif

" easy mappings for the primary (*) and the clipboard (+) selections
vmap <silent> <C-c> "*y:call setreg('+', getreg('*', 1))<CR>
nmap <silent> ,i    "*p
nmap <silent> ,I    "*P
nmap <silent> ,y    "+p
nmap <silent> ,Y    "+P
" }}}


" ---- Setup devicons and extra filetype detections {{{1
" ----
lua vim.filetype.add { extension = { log = 'log' } }

" nvim-web-devicons
lua <<EOF
  local devicons = require'nvim-web-devicons'

  devicons.setup {
    default = true,
    strict = true,
    override = {
      nginx = { icon = '', color = '#009400', cterm_color = '28',
        name = 'Nginx'
      },
      shellsession = { icon = '', color = '#cbcb41', cterm_color = '185',
        name = 'ShellSession'
      }
    },
    override_by_extension = {
      d2 = { icon = '', color = '#b1a8e5', cterm_color = '146',
        name = 'd2'
      },
      dhall = { icon = '󰴓', color = '#8e1f8e', cterm_color = '90',
        name = 'dhall'
      },
      log = { icon = '󰈙', color = '#6b8e23', cterm_color = '64',
        name = 'log'
      }
    }
  }

  devicons.set_icon_by_filetype {
    cabal = 'hs', cabalproject = 'hs', latex = 'tex', messages = 'log',
    nginx = 'nginx', pandoc = 'markdown', requirements = 'txt', rst = 'txt',
    shelloutput = 'shellsession', shellsession = 'shellsession'
  }
EOF

" vim-devicons
let g:WebDevIconsUnicodeDecorateFileNodesDefaultSymbol =
            \ v:lua.require'nvim-web-devicons'.get_default_icon().icon
let g:WebDevIconsUnicodeDecorateFileNodesExtensionSymbols =
            \ { 'cabal': '', 'd2': '', 'dhall': '󰴓', 'log': '󰈙',
            \   'svg': '󰜡', 'tex': '' }
let g:WebDevIconsUnicodeDecorateFileNodesExactSymbols =
            \ { 'cabal.project': '' }
" }}}


" ---- Setup snacks plugin (dashboard, input, picker etc.) {{{1
" ----
let g:DashboardImpl = 'snacks_dashboard'

highlight DashboardHeader
                \ cterm=NONE ctermfg=114 ctermbg=NONE
                \ gui=NONE guifg=#94d194 guibg=NONE
highlight link SnacksDashboardHeader DashboardHeader
highlight DashboardNormal
                \ cterm=NONE ctermfg=210 ctermbg=NONE
                \ gui=NONE guifg=#ffa093 guibg=NONE
highlight link SnacksDashboardTitle DashboardNormal
highlight link SnacksDashboardDesc DashboardNormal
highlight link SnacksDashboardFile DashboardNormal
highlight DashboardIcon
                \ cterm=NONE ctermfg=167 ctermbg=NONE
                \ gui=NONE guifg=#cb6e62 guibg=NONE
highlight link SnacksDashboardIcon DashboardIcon
highlight link SnacksDashboardDir DashboardIcon
highlight DashboardKey
                \ cterm=NONE ctermfg=30 ctermbg=NONE
                \ gui=NONE guifg=#009999 guibg=NONE
highlight link SnacksDashboardKey DashboardKey

let g:plug_window = 'lua Snacks.win '.
            \ '{ position = "float", border = "solid", zindex = 20 }'
let g:plug_pwindow = 'lua Snacks.win '.
            \ '{ position = "float", border = "solid", zindex = 30 }'

autocmd FileType vim-plug nnoremap <silent> <buffer> q
            \ :if b:plug_preview == 1 <Bar> pclose <Bar>
            \     let b:plug_preview = -1 <Bar>
            \ else <Bar> close <Bar> endif<CR>

lua <<EOF
  require'snacks'.setup {
    input = { enabled = true },
    picker = { enabled = true },
    notifier = { enabled = true },
    dashboard = {
      enabled = true,
      preset = {
        header = [[
                                         $$\
                                         \__|
 $$$$$$$\   $$$$$$\   $$$$$$\ $$\    $$\ $$\ $$$$$$\$$$$\
 $$  __$$\ $$  __$$\ $$  __$$\\$$\  $$  |$$ |$$  _$$  _$$\
 $$ |  $$ |$$$$$$$$ |$$ /  $$ |\$$\$$  / $$ |$$ / $$ / $$ |
 $$ |  $$ |$$   ____|$$ |  $$ | \$$$  /  $$ |$$ | $$ | $$ |
 $$ |  $$ |\$$$$$$$\ \$$$$$$  |  \$  /   $$ |$$ | $$ | $$ |
 \__|  \__| \_______| \______/    \_/    \__|\__| \__| \__|]],
        keys = {
          { icon = " ", key = "n", desc = "New file",
              action = ":enew | startinsert" },
          { icon = " ", key = "f", desc = "Find file",
              action = ":lua require'telescope.builtin'.find_files()" },
          { icon = "󰊄 ", key = "g", desc = "Live grep",
              action = ":lua require'telescope.builtin'.live_grep()" },
          { icon = "󰉓 ", key = "p", desc = "File browser",
              action = ":lua \z
              require'telescope'.extensions.file_browser.file_browser()" },
          { icon = " ", key = "c", desc = "Configuration",
              action = ":lua require'telescope.builtin'.find_files \z
              { cwd = vim.fn.stdpath('config') }" },
          { icon = "󰚰 ", key = "u", desc = "Update plugins",
              action = ":PlugUpdate" },
          { icon = "󰅚 ", key = "q", desc = "Quit",
              action = ":qa" }
        }
      },
      formats = { header = { "%s", align = "left" } },
      sections = {
        { section = "header" },
        { section = "keys", padding = 1 },
        { icon = " ", title = "Recent Files", section = "recent_files",
            indent = 2, padding = 1
        },
        { icon = " ", title = "Projects", section = "projects",
            indent = 2, padding = 1,
            action = function(dir)
              vim.fn.chdir(dir)
              require'telescope.builtin'.find_files()
            end
        }
      }
    }
  }
EOF
" }}}


" ---- Setup nvim-tree and undotree plugins {{{1
" ----
let g:loaded_netrw = 1
let g:loaded_netrwPlugin = 1

let g:nvimtree_Width = 30

lua <<EOF
  require'nvim-tree'.setup {
    sort = {
      sorter = 'case_sensitive'
    },
    view = {
      side = 'left',
      width = vim.g.nvimtree_Width
    },
    renderer = {
      group_empty = true,
      icons = {
        web_devicons = {
          file = {
            color = true
          }
        }
      }
    },
    filters = {
      dotfiles = true
    }
  }
EOF

let g:undotree_WindowLayout = 1
let g:undotree_SplitWidth = 24
let g:undotree_DiffpanelHeight = 10
let g:undotree_SetFocusWhenToggle = 0
let g:undotree_ShortIndicators = 1
let g:undotree_HighlightChangedText = 1
let g:undotree_HighlightChangedWithSign = 1
let g:undotree_TreeNodeShape = '󰘻'
let g:undotree_TreeVertShape = '│'
let g:undotree_TreeSplitShape = '⋰'
let g:undotree_TreeReturnShape = '⋱'
let g:undotree_SignAdded = ''
let g:undotree_SignChanged = ''
let g:undotree_SignDeleted = ''
let g:undotree_SignDeletedEnd = g:undotree_SignDeleted

fun s:fix_ancillary_win_layout() abort
    let equalize_width = 0
    for winid in get(v:event, 'windows', [])
        let bufnr = winbufnr(winid)
        let filetype = getbufvar(bufnr, '&filetype')
        if filetype ==# 'undotree' || filetype ==# 'diff.undotree'
            call nvim_win_set_width(winid, g:undotree_SplitWidth)
            let equalize_width = 1
        elseif filetype ==# 'NvimTree'
            call nvim_win_set_width(winid, g:nvimtree_Width)
            let equalize_width = 1
        elseif filetype ==# 'Outline'
            let equalize_width = 1
        endif
    endfor
    if equalize_width
        wincmd =
    endif
endfun

autocmd FileType diff
            \ if bufname('%') =~# '^diffpanel_\d\+$' |
            \     setlocal filetype=diff.undotree |
            \ endif
autocmd WinResized * call s:fix_ancillary_win_layout()
" }}}


" ---- Setup neoscroll plugin {{{1
" ----
lua <<EOF
  local neoscroll = require'neoscroll'

  neoscroll.setup {
    easing = 'quadratic',
    hide_cursor = false,
    duration_multiplier = 0.75,
    mappings = { '<C-u>', '<C-d>', '<C-b>', '<C-f>', 'zt', 'zz', 'zb' },
    ignored_events = { 'CursorMoved' },
    pre_hook = function()
      -- close LSP hover and other similar windows on scroll
      for _, win in ipairs(vim.api.nvim_list_wins()) do
        local conf = vim.api.nvim_win_get_config(win)
        if conf.relative == 'win' and conf.win == vim.fn.win_getid() then
          vim.api.nvim_win_close(win, false)
        end
      end
    end
  }

  for _, key in ipairs { '<S-up>', '<PageUp>' } do
    vim.keymap.set({ 'n', 'x' }, key,
      function()
        neoscroll.scroll(-0.8, { duration = 200 })
      end)
  end
  for _, key in ipairs { '<S-down>', '<PageDown>' } do
    vim.keymap.set({ 'n', 'x' }, key,
      function()
        neoscroll.scroll(0.8, { duration = 200 })
      end)
  end
EOF
" }}}


" ---- Setup telescope {{{1
" ----
lua <<EOF
  local actions = require'telescope.actions'
  local actions_fb = require'telescope'.extensions.file_browser.actions

  local function dispatch_actions(callback, callback_dir)
    return function(prompt_bufnr)
      local entry = require'telescope.actions.state'.get_selected_entry()
      if entry then
        if entry.Path:is_dir() then
          if callback_dir then
            callback_dir(prompt_bufnr)
          end
        else
          callback(prompt_bufnr)
        end
      end
    end
  end

  require'telescope'.setup {
    defaults = {
      mappings = {
        i = {
          ["<CR>"]  = actions.select_default,
          ["<C-x>"] = actions.select_horizontal,
          ["<C-j>"] = actions.select_vertical,
          ["<C-v>"] = false,
          ["<C-t>"] = actions.select_tab
        }
      }
    },
    extensions = {
      file_browser = {
        mappings = {
          i = {
            ["<CR>"]  = dispatch_actions(actions.select_default,
                                         actions.select_default),
            ["<C-x>"] = dispatch_actions(actions.select_horizontal),
            ["<C-j>"] = dispatch_actions(actions.select_vertical),
            ["<C-v>"] = false,
            ["<C-t>"] = dispatch_actions(actions.select_tab,
                                         actions_fb.change_cwd)
          }
        }
      }
    }
  }

  require'telescope'.load_extension 'file_browser'
EOF
" }}}


" ---- Setup treesitter {{{1
" ----
lua <<EOF
  local ts = require'vim.treesitter'
  local query = require'vim.treesitter.query'
  local devicons = require'nvim-web-devicons'

  local opts = vim.fn.has('nvim-0.12') == 1 and {} or { all = true }

  -- Conceal language injections by language icons from devicons
  query.add_directive('set-conceal-from-info-string!',
    function(match, _, bufnr, pred, metadata)
      local capture_id = pred[2]
      local node = match[capture_id][1]
      if not node then
        return
      end
      local lang = ts.get_node_text(node, bufnr):lower()
      -- Pandoc attribute style requires a dot before the language id
      if lang:sub(1, 1) == '.' then
        lang = lang:sub(2)
      end
      metadata.conceal = devicons.get_icon_by_filetype(lang) or ''
    end, opts)

  query.add_predicate('normalbuf?',
    function(_, _, bufnr, _, _)
      return vim.bo[bufnr].buftype == ''
    end)

  -- Register filetype pandoc as language markdown
  ts.language.register('markdown', 'pandoc')

  if vim.fn.has('nvim-0.12') == 1 then
    local ft = vim.g.ts_ensure_installed_ft
    table.insert(ft, 'pandoc')
    vim.api.nvim_create_autocmd('FileType', {
      pattern = ft,
      callback = function(ev)
        local lang = ts.language.get_lang(ev.match)
        if pcall(function() ts.start(ev.buf, lang) end) then
          if ev.match == 'haskell' then
            vim.bo[ev.buf].syntax = 'ON'
          end
        else
          vim.notify('failed to load parser for language ' .. lang .. ' ...',
                     vim.log.levels.ERROR, { title = 'nvim-treesitter' })
          vim.notify('... run ":call init#ts_update()" to install languages',
                     vim.log.levels.INFO, { title = 'nvim-treesitter' })
        end
      end
    })
    -- Incremental node selection
    -- (type vn to start selection, ]n, [n to jump to sibling nodes)
    vim.keymap.set({ 'x', 'o' }, 'n',
      function()
        if ts.get_parser(nil, nil, { error = false }) then
          require'vim.treesitter._select'.select_parent(vim.v.count1)
        end
      end, { desc = "Increment selection to the parent node" })
    vim.keymap.set('x', 'm',
      function()
        if ts.get_parser(nil, nil, { error = false }) then
          require'vim.treesitter._select'.select_child(vim.v.count1)
        end
      end, { desc = "Decrement selection to the child node" })
  else
    require'nvim-treesitter.configs'.setup {
      ensure_installed = {
        'bash', 'c', 'cmake', 'cpp', 'css', 'doxygen', 'go', 'gomod',
        'haskell', 'html', 'javascript', 'json', 'latex', 'lua', 'make',
        'markdown', 'nginx', 'perl', 'python', 'query', 'r', 'regex', 'rst',
        'rust', 'toml', 'vim', 'vimdoc', 'xml', 'yaml'
      },
      highlight = {
        enable = true,
        additional_vim_regex_highlighting = { 'haskell' },
      },
      incremental_selection = {
        enable = true,
        keymaps = {
          init_selection = "sn",
          node_incremental = "n",
          scope_incremental = "N",
          node_decremental = "m",
        }
      }
    }
  end
EOF
" }}}


" ---- Setup language servers and related stuff {{{1
" ----
let g:LspHoverWinFocusable = v:true

lua <<EOF
  require'lspkind'.init()

  local orig_open_floating_preview = vim.lsp.util.open_floating_preview

  function vim.lsp.util.open_floating_preview(contents, syntax, opts, ...)
    opts = opts or {}
    opts.border = opts.border or 'rounded'
    return orig_open_floating_preview(contents, syntax, opts, ...)
  end

  vim.lsp.log.set_level('WARN')

  local on_attach = function(client, bufnr)
    local function buf_set_option(...)
      vim.api.nvim_buf_set_option(bufnr, ...)
    end

    -- Use LSP as the handler for omnifunc
    buf_set_option('omnifunc', 'v:lua.vim.lsp.omnifunc')

    -- Use LSP as the handler for formatexpr
    buf_set_option('formatexpr', 'v:lua.vim.lsp.formatexpr()')

    -- Use LSP as the handler for tagfunc
    buf_set_option('tagfunc', '{ t -> v:lua.vim.lsp.tagfunc(t, "cr") }')

    -- Mappings
    local function buf_set_keymap_mode(mode, keys, cmd)
      vim.keymap.set(mode, keys, cmd,
        { buffer = bufnr, noremap = true, silent = true })
    end
    local function buf_set_keymap(...)
      buf_set_keymap_mode('n', ...)
    end

    buf_set_keymap('gD', vim.lsp.buf.declaration)
    buf_set_keymap('gd', vim.lsp.buf.definition)
    buf_set_keymap('gt', vim.lsp.buf.type_definition)
    if vim.fn.has('nvim-0.11') == 0 then
      buf_set_keymap('gri', vim.lsp.buf.implementation)
      buf_set_keymap('grr', vim.lsp.buf.references)
      buf_set_keymap('grn', vim.lsp.buf.rename)
      buf_set_keymap('gra', vim.lsp.buf.code_action)
      buf_set_keymap('grt', vim.lsp.buf.type_definition)
      buf_set_keymap('gO', vim.lsp.buf.document_symbol)
      buf_set_keymap_mode('i', '<C-s>', vim.lsp.buf.signature_help)
      -- nvim-0.12 adds another mapping 'grx' for vim.lsp.codelens.run()
    end
    buf_set_keymap('gi', vim.lsp.buf.incoming_calls)
    buf_set_keymap('go', vim.lsp.buf.outgoing_calls)
    buf_set_keymap('gs', vim.lsp.buf.signature_help)
    buf_set_keymap(',e', vim.diagnostic.open_float)
    buf_set_keymap('[d',
      function()
        vim.diagnostic.jump { count = -1, float = true }
      end)
    buf_set_keymap(']d',
      function()
        vim.diagnostic.jump { count = 1, float = true }
      end)
    buf_set_keymap('K',
      function()
        vim.lsp.buf.hover { focusable = vim.g.LspHoverWinFocusable }
      end)
    buf_set_keymap_mode({ 'n', 'v' }, ',F',
      function()
        vim.lsp.buf.format { async = true }
      end)
    buf_set_keymap('gp',
      function()
        vim.lsp.inlay_hint.enable(
          not vim.lsp.inlay_hint.is_enabled { bufnr = bufnr },
          { bufnr = bufnr })
      end)
    buf_set_keymap('gwa', vim.lsp.buf.add_workspace_folder)
    buf_set_keymap('gwr', vim.lsp.buf.remove_workspace_folder)
    buf_set_keymap('gwl',
      function()
        vim.print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
      end)
    buf_set_keymap('gws',
      function()
        vim.lsp.buf.workspace_symbol(vim.call('expand','<cword>'))
      end)

    -- Uncomment the next line to disable LSP semantic tokens highlights
    -- client.server_capabilities.semanticTokensProvider = nil
  end

  local capabilities = vim.lsp.protocol.make_client_capabilities()
  capabilities = require'cmp_nvim_lsp'.default_capabilities(capabilities)
  capabilities = vim.tbl_deep_extend('force', capabilities, {
    textDocument = {
      foldingRange = {
        dynamicRegistration = false,
        lineFoldingOnly = true
      },
      semanticTokens = {
        multilineTokenSupport = true
      }
    }
  })

  -- Use a loop to conveniently call 'setup' on multiple servers and
  -- map buffer local keybindings when the language server attaches
  local servers = {
    'bashls', 'clangd', 'gopls', 'hls', 'lua_ls', 'neocmake', 'perlpls',
    'rust_analyzer'
  }
  for _, lsp in ipairs(servers) do
    local setup = {
      on_attach = on_attach,
      capabilities = vim.deepcopy(capabilities)
    }
    if lsp == 'hls' then
      setup.settings = {
        haskell = {
          formattingProvider = 'fourmolu',
          plugin = {
            semanticTokens = { globalOn = true }
          }
        }
      }
      setup.filetypes = { 'haskell', 'lhaskell', 'cabal' }
    elseif lsp == 'clangd' then
      setup.cmd = { 'clangd', '--background-index', '--clang-tidy' }
    end
    vim.lsp.config[lsp] = setup
  end
  vim.lsp.enable(servers)

  -- outline.nvim
  require'outline'.setup {
    providers = {
      priority = { 'lsp', 'treesitter' },
    },
    outline_items = {
      highlight_hovered_item = true,
      auto_set_cursor = true,
      show_symbol_details = true,
      show_symbol_lineno = false,
      auto_update_events = {
        follow = { 'CursorHold' },
        items = {
          'InsertLeave', 'WinEnter', 'BufEnter', 'BufWinEnter', 'TabEnter',
          'BufWritePost'
        }
      }
    },
    guides = {
      enabled = true
    },
    preview_window = {
      auto_preview = false,
      border = 'rounded',
      winhl = 'NormalFloat:NormalFloat,FloatBorder:FloatBorder',
      winblend = 0
    },
    outline_window = {
      position = 'right',
      width = 42 + vim.o.columns % 2,
      relative_width = false,
      auto_close = false,
      show_numbers = false,
      show_cursor_line = true,
      hide_cursor = true,
      show_relative_numbers = false,
      -- use plugin beacon instead
      jump_highlight_duration = false,
      wrap = false
    },
    symbol_folding = {
      markers = { '', '' },
      autofold_depth = 1,
      auto_unfold = {
        hovered = true
      }
    },
    symbols = {
      icon_source = 'lspkind'
    },
    keymaps = {
      close = {},
      goto_location = { '<CR>', '<LeftRelease>' },
      peek_location = 'o',
      hover_symbol = 'K',
      toggle_preview = 'q',
      rename_symbol = 'r',
      code_actions = 'a',
      fold = '-',
      unfold = '+',
      fold_all = '=',
      unfold_all = 'O',
      fold_toggle = '<Tab>',
      fold_toggle_all = '<S-Tab>',
      fold_reset = 'R'
    }
  }

  -- LSP diagnostics setup
  vim.diagnostic.config {
    virtual_text = false,
    underline = true,
    signs = true,
    update_in_insert = false,
    float = { border = 'rounded' },
    jump = { wrap = true }
  }

  -- Send diagnostics to quickfix list
  do
    local method = "textDocument/publishDiagnostics"
    local default_handler = vim.lsp.handlers[method]
    vim.lsp.handlers[method] =
      function(err, method, result, client_id, bufnr, config)
        default_handler(err, method, result, client_id, bufnr, config)
        vim.diagnostic.setqflist { open = false }
      end
  end
EOF
" }}}


" ---- Setup nvim-ufo and nvim-bqf {{{1
" ----
lua <<EOF
  local ufo_virt_text = function(virtText, lnum, endLnum, width, truncate)
    local newVirtText = {}
    local suffix = (' 󰏢 %d '):format(endLnum - lnum)
    local sufWidth = vim.fn.strdisplaywidth(suffix)
    local targetWidth = width - sufWidth
    local curWidth = 0

    for _, chunk in ipairs(virtText) do
      local chunkText = chunk[1]
      local chunkWidth = vim.fn.strdisplaywidth(chunkText)
      if targetWidth > curWidth + chunkWidth then
        table.insert(newVirtText, chunk)
      else
        chunkText = truncate(chunkText, targetWidth - curWidth)
        local hlGroup = chunk[2]
        table.insert(newVirtText, { chunkText, hlGroup })
        chunkWidth = vim.fn.strdisplaywidth(chunkText)
        -- str width returned from truncate() may be less than 2nd argument,
        -- need padding
        if curWidth + chunkWidth < targetWidth then
          suffix = suffix .. (' '):rep(targetWidth - curWidth - chunkWidth)
        end
        break
      end
      curWidth = curWidth + chunkWidth
    end

    table.insert(newVirtText, { suffix, 'FoldAnno' })

    return newVirtText
  end

  local ufo = require'ufo'

  local ufo_ft_map = {
    lsp = { 'c', 'cpp', 'go', 'haskell', 'perl', 'rust' }
  }

  local ufo_provider_selector = function(bufnr, filetype, buftype)
    if buftype == 'nofile' then
      return ''
    end

    local function contains(tbl, val)
      if tbl then
        for i = 1, #tbl do
          if tbl[i] == val then
            return true
          end
        end
      end
      return false
    end

    local ret = ''
    if contains(ufo_ft_map.disabled, filetype) then
      return ''
    elseif contains(ufo_ft_map.lsp, filetype) then
      ret = { 'lsp', 'treesitter' }
    else
      ret = { 'treesitter', 'indent' }
    end

    local function buf_set_keymap(keys, cmd)
      vim.keymap.set('n', keys, cmd,
        { buffer = bufnr, noremap = true, silent = true })
    end

    buf_set_keymap('zR', ufo.openAllFolds)
    buf_set_keymap('zM', ufo.closeAllFolds)
    buf_set_keymap('zr', ufo.openFoldsExceptKinds)
    buf_set_keymap('zm', ufo.closeFoldsWith)  -- (0)zm, 1zm, 2zm etc.
    buf_set_keymap('zK', ufo.peekFoldedLinesUnderCursor)

    return ret
  end

  ufo.setup {
    provider_selector = ufo_provider_selector,
    fold_virt_text_handler = ufo_virt_text,
    close_fold_kinds_for_ft = {
      default = { 'comment', 'imports' },
      pandoc = { 'fenced_code_block' },
      rst = { 'directive' }
    },
    preview = {
      win_config = {
        border = 'none',
        winhighlight = 'NormalFloat:Folded,FloatBorder:Folded',
        winblend = 0
      }
    }
  }

  require'bqf'.setup {
    auto_enable = true,
    func_map = {
      open = 'o',
      openc = '<CR>'
    }
  }
EOF
" }}}


" ---- Completion with nvim-cmp and ultisnips settings {{{1
" ----
lua <<EOF
  local cmp = require'cmp'
  local lspkind = require'lspkind'

  cmp.setup {
    completion = {
      completeopt = 'menu,menuone,noselect'
    },
    snippet = {
      expand = function(args)
        vim.fn["UltiSnips#Anon"](args.body)
      end
    },
    mapping = cmp.mapping.preset.insert {
      ['<C-up>'] = cmp.mapping.scroll_docs(-4),
      ['<C-down>'] = cmp.mapping.scroll_docs(4),
      ['<C-space>'] = cmp.mapping.complete(),
      ['<C-e>'] = cmp.mapping.abort(),
      ['<CR>'] = cmp.mapping.confirm { select = false },
      ['<C-right>'] = cmp.mapping.confirm { select = true }
    },
    sources = cmp.config.sources {
      { name = 'nvim_lsp' },
      { name = 'ultisnips' },
      { name = 'buffer', option = { keyword_pattern = [[\k\+]] } }
    },
    formatting = {
      format = lspkind.cmp_format()
    },
    window = {
      documentation = cmp.config.window.bordered {
        border = 'rounded',
        winhighlight = 'NormalFloat:NormalFloat,FloatBorder:FloatBorder'
      }
    },
    experimental = {
      ghost_text = false
    }
  }
EOF

let g:UltiSnipsJumpForwardTrigger = '<Tab>'
let g:UltiSnipsJumpBackwardTrigger = '<S-Tab>'
" }}}


" ---- Easy navigation between tabs and buffers {{{1
" ----
set switchbuf=usetab
set nohidden

" jump to the last known cursor position on opening a buffer
let g:JumpToLastChangeOnBufOpen = 1

lua <<EOF
  _G.__initvim_init_cursor_pos = function()
    local mark = vim.api.nvim_buf_get_mark(0, '"')
    local line = mark[1]
    local col = mark[2]
    local lcount = vim.api.nvim_buf_line_count(0)
    if line > 0 and line <= lcount then
      pcall(vim.api.nvim_win_set_cursor, 0, {line, col})
      local win_id = vim.api.nvim_get_current_win()
      local win_height = vim.api.nvim_win_get_height(win_id)
      local topline = math.max(1, line - math.floor(win_height / 2))
      vim.fn.winrestview({ topline = topline })
    end
  end
EOF

autocmd BufReadPre * let b:start_jump_done = !g:JumpToLastChangeOnBufOpen
autocmd BufWinEnter *
            \ if empty(&buftype) && exists('b:start_jump_done') &&
            \     !b:start_jump_done |
            \     call v:lua.__initvim_init_cursor_pos() |
            \     let b:start_jump_done = 1 |
            \ endif

autocmd CmdwinEnter * let w:disable_wintoggle_cmd = 1

fun s:wintoggle_cmd(cmd, bufname)
    if exists('w:disable_wintoggle_cmd')
        return
    endif
    let l:bufname = a:bufname == '__Tagbar__*' &&
                \ exists('t:tagbar_buf_name') ? t:tagbar_buf_name : a:bufname
    let winnr = bufwinnr(l:bufname)
    let lastwin = winnr('$')
    let i = 1
    while i <= lastwin
        if !getwinvar(i, '&winfixheight')
            call setwinvar(i, '&winfixheight', 1)
            call setwinvar(i, 'saveheight', 1)
        else
            call setwinvar(i, 'saveheight', 0)
        endif
        let i += 1
    endwhile
    exe a:cmd
    if (l:bufname == '__Tagbar__*')
        let l:bufname = exists('t:tagbar_buf_name') ? t:tagbar_buf_name : ''
    endif
    if (!empty(l:bufname) && bufwinnr(l:bufname) != winnr)
        let t:wintoggle_tagbar_done = 1
        wincmd =
        if !exists('t:winhidden')
            let t:winhidden = {}
        endif
        if bufwinnr(l:bufname) == -1
            let t:winhidden[l:bufname] = 1
        elseif exists('t:winhidden[l:bufname]')
            unlet t:winhidden[l:bufname]
        endif
    endif
    let lastwin = winnr('$')
    let i = 1
    while i <= lastwin
        if getwinvar(i, 'saveheight')
            call setwinvar(i, '&winfixheight', 0)
        endif
        let i += 1
    endwhile
endfun

nmap <silent> <C-left>   :wincmd h<CR>
nmap <silent> <C-right>  :wincmd l<CR>
nmap <silent> <C-up>     :wincmd k<CR>
nmap <silent> <C-down>   :wincmd j<CR>
nmap <silent> z<left>    :tabp<CR>
nmap <silent> z<right>   :tabn<CR>
nmap <silent> <C-p><C-p> :Telescope file_browser<CR>
nmap <silent> <C-p>f     :Telescope find_files<CR>
nmap <silent> <C-p>g     :Telescope live_grep<CR>
nmap <silent> <C-p>z     :Telescope current_buffer_fuzzy_find<CR>
nmap <silent> <C-p>l     :Telescope spell_suggest<CR>
nmap <silent> <C-p>s     :Telescope treesitter<CR>
nmap <silent> <C-p>m     :Telescope marks<CR>

" close tab / quit vim if there are only ancillary buffers in the current tab
" after quitting the current buffer
autocmd QuitPre * call init#quit_pre_hook()
autocmd BufUnload * call init#close_last_ancillary_buffers()

" toggle commands for tagbar, undotree, nvim-tree and other ancillary buffers
nmap <silent> <C-p>o     :if g:OutlineImpl == 'Outline' <Bar>
            \ call <SID>wintoggle_cmd('Outline!', 'OUTLINE_*') <Bar>
            \ elseif g:OutlineImpl == 'tagbar' <Bar>
            \ call <SID>wintoggle_cmd('TagbarToggle', '__Tagbar__*') <Bar>
            \ endif<CR>
nmap <silent> <C-p>u     :call
            \ <SID>wintoggle_cmd('UndotreeToggle', 'undotree_*')<CR>
nmap <silent> <C-p>e     :call
            \ <SID>wintoggle_cmd('NvimTreeToggle', 'NvimTree_*')<CR>
" go to bottom-right window (tagbar etc.)
nmap <silent> <C-p>[     :wincmd b<CR>

nmap          <C-p>-     10<C-w>-
nmap          <C-p>=     10<C-w>+

" quickly toggle hlsearch highlights
nmap <silent> ,l         :if v:hlsearch <Bar> nohlsearch <Bar> else <Bar>
            \ set hlsearch <Bar> endif<CR>

" quickly toggle paste mode (note that paste mode was obsoleted in neovim)
nmap <silent> ,p         :set paste! <Bar> set paste?<CR>

" quickly toggle spellcheck
nmap <silent> ,s         :set spell! <Bar> set spell?<CR>

" disable Unicode symbols in linux console if font does not support them
let g:DisableUnicodeSymbols = &term =~? '^linux' &&
            \ empty($CONSOLEFONT_HAS_VIM_UNICODE_SYMB)

" set good line breaks
set linebreak
if g:DisableUnicodeSymbols
    set showbreak=\ >>>\ " (suppress trailing whitespace warning)
else
    set showbreak=\ \ 󱞩\ \ " (suppress trailing whitespace warning)
endif

" fold blocks with '+'
nmap +          v%zf

set timeout timeoutlen=1000 ttimeoutlen=50
set updatetime=1000

filetype plugin indent on

set spelllang=ru_ru,en_us

let g:RightBorder = 80

" follow Golang or common formatting style (expandtab etc.)
let g:FollowGoFormattingStyle = 1
autocmd FileType go
            \ if g:FollowGoFormattingStyle |
            \     setlocal noexpandtab
            \         tabstop=6 softtabstop=6 shiftwidth=6
            \         listchars=tab:\ \ ,trail:·,nbsp:⍽ |
            \     let b:RightBorderForce = 100 |
            \ else |
            \     setlocal expandtab
            \         tabstop=8 softtabstop=4 shiftwidth=4
            \         listchars=tab:󰅂\ ,trail:·,nbsp:⍽ |
            \     let b:RightBorderForce = g:RightBorder |
            \ endif |
            \ if &colorcolumn =~ '^\d\+$' |
            \     let &l:colorcolumn = b:RightBorderForce + 1 |
            \ endif |
            \ nmap <silent> <buffer> g=
            \     :let g:FollowGoFormattingStyle = !g:FollowGoFormattingStyle
            \         <Bar> set filetype=go<CR>

" follow Rust recommended style (expandtab, textwidth=99 etc.)
let g:rust_recommended_style = 1

" set sensible textwidth for tex, rst and pandoc files
autocmd FileType tex,rst,pandoc
            \ let &l:textwidth = g:RightBorder |
            \ let &l:colorcolumn = g:RightBorder + 1
" set appropriate conceallevel for tex files
autocmd FileType tex setlocal conceallevel=2
" nocindent for pandoc
autocmd FileType pandoc setlocal nocindent
" conceal lines in LSP hover windows
autocmd FileType markdown
            \ if &buftype == 'nofile' |
            \     setlocal conceallevel=3 concealcursor=n |
            \ endif
" disable airline in floating windows
autocmd WinNew *
            \ let _win = nvim_win_get_config(win_getid(expand('<amatch>'))) |
            \ if !empty(_win.relative) |
            \     let w:airline_disable_statusline = 1 |
            \ endif |
            \ unlet _win
" disable airline in snacks windows and cmp menus
autocmd FileType snacks_dashboard,snacks_input,snacks_notif,cmp_*
            \ let b:airline_disable_statusline = 1

" disable autocommenting lines following a commented line
autocmd FileType c,cpp
            \ setlocal comments=sO:*\ -,mO:*\ \ ,exO:*/,s1:/*,mb:*,ex:*/,f://

set wildmenu
set wildmode=list:longest,full
set wildoptions=tagfile

" insert combining acute accent when writing Russian texts easily
imap <C-v>ё  <C-v>u0301

autocmd BufRead *.csv setlocal nomodeline

nmap <silent> ,vv :Inspect<CR>
nmap <silent> ,vt :InspectTree<CR>
nmap <silent> ,vf :GetFgColorUnderCursor<CR>
nmap <silent> ,vb :GetBgColorUnderCursor<CR>

lua <<EOF
  require'ts_context_commentstring'.setup {
    enable_autocmd = false
  }
EOF

" nerdcommenter settings
let g:NERDSpaceDelims = 1
let g:NERDDefaultAlign = 'left'
autocmd VimEnter *
            \ for [_modes, _map, _cmd] in
            \         [['nx', ',cc', 'NERDCommenterComment'],
            \          ['nx', ',cu', 'NERDCommenterUncomment'],
            \          ['nx', ',ct', 'NERDCommenterToggle'],
            \          ['nx', ',cs', 'NERDCommenterSexy'],
            \          ['n',  ',ce', 'NERDCommenterToEOL']] |
            \     call init#with_local_commentstring(_modes, _map, _cmd) |
            \ endfor |
            \ unlet _modes _map _cmd

" beacon settings
let g:beacon_enable = 0
let g:beacon_show_jumps = 0
autocmd VimEnter * if !&diff | let g:beacon_enable = 1 | endif
nmap <silent> <space> :Beacon<CR>
" }}}


" ---- Git-related plugins settings {{{1
" ----
let g:git_messenger_no_default_mappings = v:true
nmap ,g <Plug>(git-messenger)

let g:git_messenger_floating_win_opts = { 'border': 'rounded' }
let g:git_messenger_popup_content_margins = v:false

nmap <silent> ,ha   :GV<CR>
nmap <silent> ,hf   :GV!<CR>
nmap          ,hB   :Git blame<CR>
nmap          ,hl   :Git log <C-r>=expand("<cword>")<CR><CR>

lua <<EOF
  require'gitsigns'.setup {
    signs = {
      add          = { text = '│' },
      change       = { text = '│' },
      delete       = { text = '_' },
      topdelete    = { text = '‾' },
      changedelete = { text = '~' },
      untracked    = { text = '┆' }
    },
    attach_to_untracked = false,
    current_line_blame = false,
    sign_priority = 6,
    preview_config = {
      border = 'rounded',
      style = 'minimal',
      relative = 'cursor',
      row = 0,
      col = 1
    },
    on_attach = function(bufnr)
      local gs = package.loaded.gitsigns

      local function map(mode, l, r, opts)
        opts = opts or {}
        opts.buffer = bufnr
        vim.keymap.set(mode, l, r, opts)
      end

      -- Navigation
      map('n', ']c',
        function()
          if vim.wo.diff then return ']c' end
          vim.schedule(function() gs.nav_hunk('next') end)
          return '<Ignore>'
        end, { expr = true })

      map('n', '[c',
        function()
          if vim.wo.diff then return '[c' end
          vim.schedule(function() gs.nav_hunk('prev') end)
          return '<Ignore>'
        end, { expr = true })

      -- Actions
      map({ 'n', 'v' }, '<leader>hs', ':Gitsigns stage_hunk<CR>')
      map({ 'n', 'v' }, '<leader>hr', ':Gitsigns reset_hunk<CR>')
      map('n', '<leader>hS', gs.stage_buffer)
      map('n', '<leader>hR', gs.reset_buffer)
      map('n', '<leader>hp', gs.preview_hunk)
      map('n', '<leader>hb', function() gs.blame_line { full = true } end)
      map('n', '<leader>tb', gs.toggle_current_line_blame)
      map('n', '<leader>hd', gs.diffthis)
      map('n', '<leader>hD', function() gs.diffthis('~') end)
      map('n', '<leader>td', gs.toggle_deleted)
      map('n', '<leader>tw', gs.toggle_word_diff)

      -- Text object
      map({ 'o', 'x' }, 'ih', ':<C-U>Gitsigns select_hunk<CR>')
    end
  }
EOF
" }}}


" ---- Committia settings {{{1
" ----
let g:committia_hooks = {}

fun g:committia_hooks.edit_open(info)
    setlocal spell

    " If no commit message, start with insert mode
    if a:info.vcs ==# 'git' && getline(1) ==# ''
        startinsert
    endif

    " Scroll the diff window from insert mode
    imap <buffer><C-down> <Plug>(committia-scroll-diff-down-half)
    imap <buffer><C-up> <Plug>(committia-scroll-diff-up-half)
endfun
" }}}


" ---- Lexima settings {{{1
" ----
let g:lexima_no_default_rules = 1

" load lexima rules on the first switch to insert mode after autocmd
" InsertEnter of plugin vim-xkbswitch was done: this is to avoid translating
" insert mappings with Э, э, etc., which will break normal entering of such
" characters; to fulfill this, the rules are declared and enabled with
" autocmd InsertEnter in after/plugin/lexima.vim
" }}}


" ---- Emulate file-line plugin for any new file and file autocompletion {{{1
" ----
let g:loaded_file_line = 1

fun s:file_line(file)
    let l:parts = matchlist(a:file, '\(.\{-1,}\):\(\d\+\)\%(:\(\d\+\)\)\?$')
    if empty(l:parts) || !filereadable(l:parts[1])
        if !empty(glob(escape(a:file, '[]*?').'*')) && empty(&buftype)
            call feedkeys(':e '.a:file."\<Tab>", 't')
        endif
        return
    endif
    let l:bufn = bufnr('%')
    exe 'keepalt edit' fnameescape(l:parts[1])
    exe 'bwipeout' l:bufn
    filetype detect
    lua require'editorconfig'.config(vim.api.nvim_get_current_buf())
    exe l:parts[2]
    if foldlevel(l:parts[2]) > 0
        normal! zv
    endif
    if !empty(l:parts[3])
        exe 'normal!' l:parts[3].'|'
    endif
    normal! zz
    let b:start_jump_done = 1
endfun

autocmd BufNewFile * call s:file_line(expand('<afile>'))
" }}}


" ---- Airline settings {{{1
" ----
let g:airline_powerline_fonts = 1
let g:airline_theme = 'gruvbox_material'
let g:airline_detect_iminsert = 1
let g:airline#extensions#keymap#enabled = 0
let g:airline#extensions#xkblayout#enabled = 0
let g:airline#extensions#tagbar#flags = 'f'
let g:airline#extensions#tabline#enabled = 1
let g:airline#extensions#tabline#show_tabs = 1
let g:airline#extensions#tabline#show_buffers = 0
let g:airline#extensions#tabline#buffer_nr_show = 0
let g:airline#extensions#tabline#show_close_button = 0
let g:airline#extensions#tabline#show_tab_count = 0
let g:airline#extensions#tabline#tab_min_count = 1
let g:airline#extensions#tabline#formatter = 'default'
let g:airline#extensions#tabline#fnamemod = ':~:.'
let g:airline#extensions#tabline#tabs_label = '󰠷'
let g:airline#extensions#tabline#tabtitle_formatter =
            \ 'init#tabline_title_formatter'
let g:airline#extensions#tabline#tabnr_formatter =
            \ 'init#tabline_tabnr_formatter'

" see https://github.com/vim-airline/vim-airline/issues/2704
let g:airline#extensions#whitespace#symbol = ''

let g:airline_theme_patch_func = 'init#airline_theme_patch'

let s:SudoAdminIcon = g:DisableUnicodeSymbols ? '' : ' '

" load custom g:airline_section_a once at the first BufWinEnter event
" (note that it happens before VimEnter!)
autocmd BufWinEnter,VimEnter * call init#setup_airline(s:SudoAdminIcon)
" }}}


" ---- Pandoc settings {{{1
" ----
let g:pandoc#modules#disabled = ['menu', 'spell', 'folding']
let g:pandoc#formatting#mode = 'ha'
let g:pandoc#formatting#textwidth = g:RightBorder
" syntax and folding is up to treesitter!
" let g:pandoc#folding#mode = 'stacked'
" let g:pandoc#folding#level = 1
" let g:pandoc#folding#fold_fenced_codeblocks = 1
" let g:pandoc#folding#fdc = 0
let g:pandoc#after#modules#enabled = ['tablemode']
let g:pandoc#biblio#sources = 'b'

" regard any README.md as a gfm file and setup the right equalprg
autocmd FileType pandoc
            \ let b:PandocMarkdownFlavor =
            \     expand('%:t') ==? "README.md" ? "gfm" : "markdown" |
            \ let g:pandoc#formatting#equalprg = "pandoc -t ".
            \     b:PandocMarkdownFlavor." --columns ".
            \     g:pandoc#formatting#textwidth |
            \ let &l:equalprg = g:pandoc#formatting#equalprg.' '.
            \     g:pandoc#formatting#extra_equalprg
" format inside paragraph (delete trailing spaces left when using 'ha' mode)
autocmd FileType pandoc nmap <silent> <buffer> g= vip=
" }}}


" ---- Source code tags and grep settings {{{1
" ----
set tagstack

" mapping for moving forward in the tagstack
nmap ,T  :tag<CR>

" mappings for opening/closing various preview windows
nmap <silent> ,,   :call init#open_tag("<C-r>=expand('<cword>')<CR>")<CR>
nmap <silent> ,<   :call init#close_tag_win()<CR>
nmap <silent> ,qo  :botright copen<CR>
nmap <silent> ,qq  :cclose<CR>

nmap <silent> ,U   :call init#win_occupy_vert_space(g:OutlineImpl)<CR>

" gutentags settings
let g:gutentags_exclude_filetypes = ['svn', 'cvs', 'gitcommit', 'hgcommit']
" }}}


" ---- Switching to alternative source code files {{{1
" ----
nmap <silent> ,aa  :FSHere<CR>
nmap <silent> ,as  :FSSplitAbove<CR>
nmap <silent> ,ax  :FSSplitAbove<CR>
nmap <silent> ,av  :FSSplitRight<CR>
nmap <silent> ,aj  :FSSplitRight<CR>
nmap <silent> ,at  :FSTab<CR>

" fswitch settings for opening buffers
augroup fswitch
    au!
    autocmd BufEnter *.{cpp,cc,cxx,c++} let b:fswitchdst = 'hpp,hh,h' |
            \ let b:fswitchlocs = '../include,./' | let b:fsnonewfiles = 'on'
    autocmd BufEnter *.c let b:fswitchdst = 'h' |
            \ let b:fswitchlocs = '../include,./' | let b:fsnonewfiles = 'on'
    autocmd BufEnter *.{hpp,hh,icc} let b:fswitchdst = 'cpp,cc,cxx,c++' |
            \ let b:fswitchlocs = '../src,./' | let b:fsnonewfiles = 'on'
    autocmd BufEnter *.h let b:fswitchdst = 'cpp,cc,cxx,c++,c' |
            \ let b:fswitchlocs = '../src,./' | let b:fsnonewfiles = 'on'
augroup END
" }}}


" ---- Commands and mappings for formatting hints highlights {{{1
" ----
highlight FormatHints term=standout
            \ cterm=NONE ctermfg=244 ctermbg=229
            \ gui=NONE guifg=#808080 guibg=#ffffaf
" restore FormatHints after switching to a color scheme that may clear it off
autocmd ColorScheme * highlight FormatHints term=standout
            \ cterm=NONE ctermfg=244 ctermbg=229
            \ gui=NONE guifg=#808080 guibg=#ffffaf

fun s:update_right_border()
    let b:RightBorder =
                \ exists('b:RightBorderForce') ? b:RightBorderForce :
                \ (&textwidth > 0 ? &textwidth : g:RightBorder) |
endfun

command -bar ShowFormatHints call init#formathints()
command -bar HideFormatHints call init#formathints_hide()
command      HideDosEols     call init#doseol_hide()

nmap <silent> ,f :if !exists("w:m1") <Bar><Bar> w:m1 == 0 <Bar>
            \ ShowFormatHints <Bar> echo "Show format hints" <Bar> else <Bar>
            \ HideFormatHints <Bar> echo "Hide format hints" <Bar> endif<CR>
nmap          ,r :HideDosEols<CR>
nmap <silent> ,m :if &colorcolumn =~ '^\d\+$' <Bar>
            \ setlocal colorcolumn= <Bar> elseif !&colorcolumn <Bar>
            \ call <SID>update_right_border() <Bar>
            \ let &l:colorcolumn = b:RightBorder + 1 <Bar> endif<CR>

" adjust colorcolumn and g:RightAlign_RightBorder when entering a buffer with
" different value of 'textwidth'
autocmd BufEnter *
            \ call s:update_right_border() |
            \ let g:RightAlign_RightBorder = b:RightBorder |
            \ if &colorcolumn =~ '^\d\+$' |
            \     let &l:colorcolumn = b:RightBorder + 1 |
            \ endif

" show colorcolumn when committing to svn, cvs or other VCS
autocmd FileType svn,cvs,gitcommit,hgcommit
            \ let &l:textwidth = g:RightBorder |
            \ let &l:colorcolumn = g:RightBorder + 1
" }}}


" ---- Tagbar settings {{{1
" ----
if executable('ctags-universal')
    " prefer Universal ctags in Ubuntu
    " (in Fedora, ctags executable is always Universal ctags)
    let g:tagbar_ctags_bin = 'ctags-universal'
endif
let g:tagbar_width = 42 + &columns % 2
let g:tagbar_sort = 0

if g:DisableUnicodeSymbols
    let g:tagbar_iconchars = ['+', '-']
endif

" switch to a normal buffer when leaving a tab
autocmd TabLeave * if &filetype == g:OutlineImpl | wincmd p | endif

autocmd BufNewFile,BufReadPre *.snippets let b:tagbar_ignore = 1

let g:tagbar_win_ft_skip = ['tagbar', g:DashboardImpl]

fun s:open_tagbar(buf_enter)
    if a:buf_enter && exists('b:open_tagbar_done')
        return
    endif
    let b:open_tagbar_done = 1
    if &diff || index(g:tagbar_win_ft_skip, &filetype) != -1 ||
                \ exists('t:winhidden[t:tagbar_buf_name]')
        return
    endif
    if empty(&buftype)
        setlocal buflisted
    endif
    call s:wintoggle_cmd('call tagbar#autoopen(0)', '__Tagbar__*')
endfun

let s:OutlineNoResponsePattern =
            \ '^[[:space:]]*(outline) No response from provider '

fun s:refresh_outline(timer_id)
    OutlineRefresh
    let last_msg = execute('1mess')
    if last_msg =~ s:OutlineNoResponsePattern
        lua vim.api.nvim_echo({{ '', '' }}, false, {})
    endif
endfun

fun s:open_outline()
    let cursor = &guicursor
    call s:wintoggle_cmd('OutlineOpen!', 'OUTLINE_*')
    " revert to the original cursor as outline can change it due to some bug
    let &guicursor = cursor
    call timer_start(500, 's:refresh_outline', {'repeat': 4})
endfun

fun s:schedule_open_outline(ev)
    if &diff || exists('t:open_outline_scheduled') ||
                \ !v:lua.require'outline.providers'.has_provider()
        return
    endif
    let lsp = v:lua.require'outline.providers'.find_provider().name == 'lsp'
    let last_msg = execute('1mess')
    if last_msg =~ s:OutlineNoResponsePattern
        lua vim.api.nvim_echo({{ '', '' }}, false, {})
    endif
    if a:ev == 1 && lsp || a:ev == 0 && !lsp || a:ev == 2
        let t:open_outline_scheduled = 1
        call timer_start(200, {-> s:open_outline()})
    endif
endfun

" outline implementation can be 'outline' (preferred) or 'tagbar'
let g:OutlineImpl = 'Outline'

if g:OutlineImpl == 'tagbar'
    " automatically open tagbar on vim's start or a new tab is open if
    " filetype of the open file is supported by ctags and tagbar (when not
    " in diff mode);
    autocmd BufEnter * call s:open_tagbar(1)
    " BufWritePost shall trigger tagbar opening on the first write to
    " a new file
    autocmd BufWritePost * call s:open_tagbar(0)
elseif g:OutlineImpl == 'Outline'
    " schedule opening the outline window, it can also be opened manually
    " with :OutlineOpen! or <C-p>o
    autocmd BufEnter * call s:schedule_open_outline(0)
    autocmd LspAttach * call s:schedule_open_outline(1)
    autocmd BufWritePost * call s:schedule_open_outline(2)
endif

" setting specific ambiwidth prevents from printing garbage in the first two
" columns on the second row of the screen when tagbar automatically opens on
" vim loading (the issue was introduced in vim v8.0.0567)
set ambiwidth=single

let g:tagbar_type_haskell = {
    \ 'ctagsbin'    : 'hasktags',
    \ 'ctagsargs'   : '-x -c -o-',
    \ 'kinds'       : [
    \     'm:modules:0:1',
    \     'd:data:0:1',
    \     'd_gadt:data gadt:0:1',
    \     'nt:newtype:0:1',
    \     'c:classes:0:1',
    \     'i:instances:0:1',
    \     'cons:constructors:0:1',
    \     'c_gadt:constructor gadt:0:1',
    \     'c_a:constructor accessors:1:1',
    \     't:type names:0:1',
    \     'pt:pattern types:0:1',
    \     'pi:pattern implementations:0:1',
    \     'ft:function types:0:1',
    \     'fi:function implementations:0:1',
    \     'o:others:0:1'
    \ ],
    \ 'sro'          : '.',
    \ 'kind2scope'   : {
    \     'm'        : 'module',
    \     'd'        : 'data',
    \     'd_gadt'   : 'd_gadt',
    \     'c_gadt'   : 'c_gadt',
    \     'nt'       : 'newtype',
    \     'cons'     : 'cons',
    \     'c_a'      : 'accessor',
    \     'c'        : 'class',
    \     'i'        : 'instance'
    \ },
    \ 'scope2kind'   : {
    \     'module'   : 'm',
    \     'data'     : 'd',
    \     'newtype'  : 'nt',
    \     'cons'     : 'c_a',
    \     'd_gadt'   : 'c_gadt',
    \     'class'    : 'ft',
    \     'instance' : 'ft'
    \ }
\ }
" }}}


" ---- Haskell settings {{{1
" ----
let g:haskell_indent_if = 4
let g:haskell_indent_case = 4
let g:haskell_indent_before_where = 4
let g:haskell_indent_after_bare_where = 4
let g:haskell_indent_guard = 4
let g:haskell_indent_in = 0
" }}}


" ---- Better mappings for plugin Mark {{{1
" ----
nmap <C-k><C-k> <Plug>MarkSet
nmap <C-k>r     <Plug>MarkRegex
vmap <C-k><C-k> <Plug>MarkSet
vmap <C-k>r     <Plug>MarkRegex
nmap <C-k>i     <Plug>MarkPartialWord
nmap <C-k>n     <Plug>MarkSearchCurrentNext
nmap <C-k>p     <Plug>MarkSearchCurrentPrev
nmap <C-k>]     <Plug>MarkSearchAnyNext
nmap <C-k>[     <Plug>MarkSearchAnyPrev
nmap <C-k>c     <Plug>MarkAllClear
nmap <C-k>t     <Plug>MarkToggle
nmap <C-k>s     :MarkSave<CR>
nmap <C-k>l     :MarkLoad<CR>

" adjust highlight priorities between plugins Mark and Illuminate
let g:mwMaxMatchPriority = -10
let g:Illuminate_highlightPriority = -20
" }}}


" ---- Treesitter-context and nvim_context_vt plugins settings {{{1
" ----
lua <<EOF
  require'treesitter-context'.setup {
    enable = true,
    throttle = false,
    pin = false,
    max_lines = 0,
    patterns = {
      haskell = {
        'bind', 'conditional', 'data_type', 'do', 'match', 'multi_way_if'
      },
      json = {
        'pair'
      },
      rust = {
        'enum', 'impl_item', 'struct'
      },
      yaml = {
        'block_mapping_pair'
      }
    }
  }
EOF

if g:DisableUnicodeSymbols
    let g:ContextTrailingMarker = '<-- '
    let g:ContextNewlineMarker = ' .. '
else
    let g:ContextTrailingMarker = '  '
    let g:ContextNewlineMarker = ' ␤ '
endif

lua <<EOF
  local ts = require'vim.treesitter'
  local context_vt_utils = require'nvim_context_vt.utils'
  local min_node_size = 21

  local function is_ft_function(node, ft)
    return ft == 'haskell' and node:type() == 'function'
        or ft == 'rust' and node:type() == 'function_item'
  end

  local function find_node(node, type)
    local children = node:named_children()
    for _, child in ipairs(children) do
      if child:type() == type then
        return child
      end
    end
    for _, child in ipairs(children) do
      local deep_child = find_node(child, type)
      if deep_child ~= nil then
        return deep_child
      end
    end
    return nil
  end

  require'nvim_context_vt'.setup {
    disable_ft = { 'bash', 'haskell', 'markdown', 'pandoc', 'perl' },
    custom_parser = function(node, ft)
      local is_function_definition = node:type() == 'function_definition'
      local is_function = is_function_definition or is_ft_function(node, ft)
      local start_line, _, end_line, _ = ts.get_node_range(node)
      if not is_function and end_line - start_line < min_node_size then
        return nil
      end
      local node_text = vim.split(ts.get_node_text(node, 0), '\n')
      local text = node_text[1]
      if is_function_definition then
        local decl = find_node(node, 'function_declarator')
        if decl ~= nil then
          local start_line_decl, _, _, _ = ts.get_node_range(decl)
          if start_line_decl ~= nil then
            local offset = start_line_decl - start_line
            for i = 1, offset do
              text = text .. vim.g.ContextNewlineMarker
              local next_node = node_text[i + 1]
              if next_node ~= nil then
                text = text .. string.gsub(next_node, '^%s+', '')
              end
            end
          end
        end
      else
        if not string.match(text, '%S+%s+') and #node_text > 1 then
          text = text .. vim.g.ContextNewlineMarker
          local next_node = node_text[2]
          if next_node ~= nil then
            text = text .. string.gsub(next_node, '^%s+', '')
          end
        end
      end
      return vim.g.ContextTrailingMarker .. text
    end,
    custom_validator = function(node, ft, opts)
      if node:type() == 'for_loop' then
        return true
      end
      return context_vt_utils.default_validator(node, ft, opts)
    end
  }
EOF
" }}}


" ---- Tablemode settings {{{1
" ----
let g:table_mode_verbose = 1
" }}}


" ---- LanguageTool settings {{{1
" ----
let g:languagetool_jar =
            \ '/usr/share/LanguageTool/languagetool-commandline.jar'
" }}}


" ---- Automatic keyboard layout switching upon entering/leaving {{{1
" ---- insert mode using xkb-switch utility and plugin xkbswitch
" ----
let g:XkbSwitchEnabled = 1
let g:XkbSwitchIMappings = ['ru']
let g:XkbSwitchNLayout = 'us'
let g:XkbSwitchILayout = 'us'
let g:XkbSwitchSkipIMappings =
            \ {'c'   : ['.', '>', ':', '{<CR>', '/*', '/*<CR>'],
            \  'cpp' : ['.', '>', ':', '{<CR>', '/*', '/*<CR>']}
let g:XkbSwitchAssistNKeymap = 1    " for commands f and r
let g:XkbSwitchDynamicKeymap = 1
let g:XkbSwitchKeymapNames =
            \ {'ru' : 'russian-jcukenwin', 'de' : 'german-qwertz'}
" quickly toggle keyboard layout for f and r commands in normal mode
" (<C-^> also switches keyboard layout in search mode)
let g:XkbSwitchIminsertToggleKey = '<C-^>'
let g:XkbSwitchIminsertToggleEcho = 0

let g:XkbSwitchIEnterHook = 'init#xkb_switch_ienter_hook'

" automatic keyboard layout switching in a simple dictionary in insert mode
" (may use vimwiki or tablemode engine)
let g:mdictImpl = 'tablemode'
let g:mdictBaseColors = {'original':   [189, '#d7d7ff'],
                       \ 'translated': [194, '#d7ffd7'],
                       \ 'extra':      [191, '#d7ff5f']}

augroup mdict
    au!
    autocmd BufNewFile,BufRead *.mdict setlocal textwidth=0 | EnableXkbSwitch
    if g:mdictImpl == 'vimwiki'
        " filetype is a subclass of vimwiki and must have extension '.mdict';
        " there must exist syntax support in dedicated script
        " $HOME/.vim/after/syntax/vimwiki.vim to define matches for original
        " and translated colums 'mdictOriginal' and 'mdictTranslated'
        autocmd BufNewFile,BufRead *.mdict setlocal ft=vimwiki
        autocmd BufNewFile         *.mdict VimwikiTable 2 2
        autocmd BufNewFile         *.mdict delete | startinsert
    elseif g:mdictImpl == 'tablemode'
        autocmd BufNewFile,BufRead *.mdict setlocal ft=_mdict_
        autocmd BufNewFile,BufRead *.mdict let g:table_mode_auto_align = 0
        autocmd BufNewFile,BufRead *.mdict TableModeEnable
        autocmd BufNewFile,BufRead *.mdict call init#mdict_syntax_load()
        " convenient imaps <C-Up> and <C-Down> to insert bars into the table
        autocmd BufNewFile,BufRead *.mdict imap <C-up> <Bar><Space>
        autocmd BufNewFile,BufRead *.mdict imap <C-down> <Bar>
    endif
augroup END

let g:XkbSwitchSyntaxRules = [
            \ {'pat': '*.mdict', 'in': ['mdictOriginal', 'mdictTranslated']} ]
" }}}


" ---- Settings for plugins right_align and prev_indent {{{1
" ----
let g:RightAlign_RightBorder = g:RightBorder
let g:RightAlign_ShiftRound = 1

imap <silent> <C-b>       <Plug>RightAlign
nmap <silent> <C-k>b      :RightAlign<CR>
vmap <silent> <C-k>b      :RightAlign<CR>

imap <silent> <C-g><C-g>  <Plug>PrevIndent
nmap <silent> <C-k>k      :PrevIndent<CR>
imap <silent> <C-g>g      <Plug>AlignWith
nmap <silent> <C-k>g      :AlignWith<CR>
" }}}


" ---- Settings for plugin publish_helper {{{1
" ----
let g:PhHighlightEngine = 'treesitter'
let g:PhLinenrAsTblColumn = 1
let g:PhHtmlPreAttrs =
            \ 'style="white-space: pre-wrap; background: #2E3436; '.
            \ 'padding: 12px; font-size: 16px"'
let g:PhLinenrColumnAttrs =
            \ 'style="font-size: 16px; color: #82766C; background: #2E3436"'
let g:PhLinenrColumnBorderAttrs = '1px solid'
let g:PhLinenrColumnWidth = '2.5em'
let g:PhLinenrFgColor = '#204A87'
let g:PhLinenrTblBgColor = '#2E3436'
let g:PhLinenrTblBorderSpacing = '12px'
" }}}

