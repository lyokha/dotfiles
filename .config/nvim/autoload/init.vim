" vim: set fdm=marker fdl=0:

" ---- Functions for rendering window titles {{{1
" ----
let s:ancillary_buffer_title =
            \ { 'alpha':            { 'icon': '󰀫', 'text': '[vim]' },
            \   'snacks_dashboard': { 'icon': '󰨝', 'text': '[vim]' },
            \   'vim-plug':         { 'icon': '', 'text': '[plugins]' },
            \   'qf':               { 'icon': '󰠶', 'text': '[quickfix]' },
            \   'NvimTree':         { 'icon': '', 'text': '[files]' },
            \   'Outline':          { 'icon': '󰠶', 'text': '[outline]' },
            \   'tagbar':           { 'icon': '󰠶', 'text': '[tagbar]' },
            \   'undotree':         { 'icon': '', 'text': '[undo]' },
            \   'diff.undotree':    { 'icon': '', 'text': '[diff]' },
            \   'TelescopePrompt':  { 'icon': '', 'text': '[telescope]' }
            \ }

lua <<EOF
  _G.__initvim_get_title_devicon_icon = function()
    local devicons = require'nvim-web-devicons'
    local default_icon = devicons.get_default_icon().icon
    local txt_icon = devicons.get_icon_by_filetype('text')
    local icon = devicons.get_icon_by_filetype(vim.bo.filetype)
    if icon == default_icon or icon == txt_icon then
      icon = devicons.get_icon(
        vim.fn.fnamemodify(vim.b.title_devicon_bufname, ':t'),
        vim.fn.fnamemodify(vim.b.title_devicon_bufname, ':e'))
    end
    vim.b.title_devicon_icon = icon
  end
EOF

fun init#get_title_text()
    let showtagbar = &filetype == 'tagbar' &&
                \ (!exists('t:wintoggle_tagbar_done') ||
                \ exists('t:winhidden[t:tagbar_buf_name]'))
    let bufname = showtagbar ? bufname(winbufnr(winnr('#'))) : bufname()
    let icon = exists('g:StaticTitleIcon') ? g:StaticTitleIcon : ''
    if empty(icon)
        let ancillary_buffers =
                    \ ['alpha', 'snacks_dashboard', 'vim-plug', 'qf',
                    \  'NvimTree', 'Outline', 'undotree', 'diff.undotree',
                    \  'TelescopePrompt']
        if index(ancillary_buffers, &filetype) != -1 ||
                    \ (&filetype == 'tagbar' && !showtagbar)
            let title = s:ancillary_buffer_title[&filetype]
            let icon = title['icon']
            let text = title['text']
        else
            let b:title_devicon_bufname = bufname
            call v:lua.__initvim_get_title_devicon_icon()
            let icon = b:title_devicon_icon
            let text = pathshorten(fnamemodify(bufname, ':~:.'), 1)
        endif
    endif
    " NOTE: below is the Unicode En Space!
    return icon.' '.text
endfun

fun init#get_title_modified()
    let showtagbar = &filetype == 'tagbar' &&
                \ (!exists('t:wintoggle_tagbar_done') ||
                \ exists('t:winhidden[t:tagbar_buf_name]'))
    if showtagbar || !&modifiable
        return ''
    endif
    return '%m'
endfun
" }}}


" ---- Functions to setup airline {{{1
" ----
let s:airline_loaded = 0

fun init#airline_theme_patch(palette)
    if !has_key(a:palette.accents, 'red_bold')
        let a:palette.accents.red_bold = ['#d70000', '', 160, '', 'bold']
    endif
endfun

fun init#setup_airline(sudo_icon)
    if !s:airline_loaded
        " sudo indicator, this must work with both sudo -e and
        " alias svim='sudo XDG_CONFIG_HOME=$HOME/.config '`
        "                `'XDG_DATA_HOME=$HOME/.local/share nvim'
        call airline#parts#define('sudo', {
            \ 'text': a:sudo_icon.'SUDO',
            \ 'condition': '!empty($SUDO_USER) || $_ =~# "/sudo$"',
            \ 'accent': 'red_bold'
            \ })
        let g:airline_section_a =
                    \ airline#section#create_left(
                    \     ['mode', 'sudo', 'crypt', 'paste', 'keymap',
                    \      'spell', 'capslock', 'xkblayout', 'iminsert']
                    \ )
        AirlineRefresh
        let s:airline_loaded = 1
    endif
endfun

fun init#tabline_title_formatter(n)
    let buflist = tabpagebuflist(a:n)
    let winnr = tabpagewinnr(a:n)
    let curbufnr = bufnr()
    let bufnr = index(buflist, curbufnr) < 0 ? buflist[winnr - 1] : curbufnr
    let bufname = bufname(bufnr)
    let filetype = getbufvar(bufnr, '&filetype')
    let ancillary_buffers =
                \ ['qf', 'NvimTree', 'tagbar', 'Outline', 'undotree',
                \  'diff.undotree', 'TelescopePrompt']
    if index(ancillary_buffers, filetype) != -1
        let title = s:ancillary_buffer_title[filetype]
        let icon = title['icon']
        let text = title['text']
    else
        let icon = WebDevIconsGetFileTypeSymbol(bufname)
        let text = airline#extensions#tabline#formatters#default#format(
                    \ bufname, [])
    endif
    " mirror tabline title contents against the buffer's title
    return g:WebDevIconsTabAirLineAfterGlyphPadding.icon.
                \ g:WebDevIconsTabAirLineBeforeGlyphPadding.text
endfun

fun init#tabline_tabnr_formatter(n, bufs)
    return ''
endfun
" }}}


" ---- Functions to setup XkbSwitchIEnterHook {{{1
" ----
highlight link BeaconNLayout Cursor
highlight BeaconOtherLayout guibg=#87ff5f ctermbg=119  " #5f00af is also good

fun s:xkb_switch_revert_beacon_highlight(id)
    highlight! link Beacon BeaconDefault
endfun

let s:HighlightIEnterHookNLayout = 1

fun init#xkb_switch_ienter_hook(old, new)
    if &ft == '_mdict_'
        return
    endif
    let nlayout = a:new == g:XkbSwitchNLayout
    if nlayout && !s:HighlightIEnterHookNLayout
        return
    endif
    let save_beacon_size = g:beacon_size
    let g:beacon_size = 20
    let beacon_bg = nlayout ? 'BeaconNLayout' : 'BeaconOtherLayout'
    exe 'highlight! link Beacon '.beacon_bg
    Beacon
    let g:beacon_size = save_beacon_size
    call timer_start(500, 's:xkb_switch_revert_beacon_highlight')
endfun
" }}}


" ---- Function to make local commentstring aware mappings {{{1
" ----
fun init#with_local_commentstring(modes, map, cmd)
    let update_commentstring = "lua require'ts_context_commentstring'".
                \ '.update_commentstring()'
    let vcount = '(v:count == 0 ? "" : v:count)'
    for mode in (a:modes ==# '') ? [''] : split(a:modes, '\zs')
        exe mode.'map <silent> '.a:map.
                    \ ' <Cmd>let _save_commentstr = &commentstring'.
                    \ ' <Bar> exe "'.update_commentstring.
                    \ '" <Bar> exe "normal ".'.vcount.'."<Plug>'.a:cmd.
                    \ '" <Bar> let &l:commentstring = _save_commentstr'.
                    \ ' <Bar> unlet _save_commentstr<CR>'
    endfor
endfun
" }}}


" ---- Functions to deal with ancillary buffers {{{1
" ----
fun init#fix_ancillary_win_layout() abort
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
        horizontal wincmd =
    endif
endfun

fun init#wintoggle_cmd(cmd, bufname)
    if exists('w:disable_wintoggle_cmd')
        return
    endif
    let l:bufname = a:bufname == '__Tagbar__*' &&
                \ exists('t:tagbar_buf_name') ? t:tagbar_buf_name : a:bufname
    let winnr = bufwinnr(l:bufname)
    exe a:cmd
    if (l:bufname == '__Tagbar__*')
        let l:bufname = exists('t:tagbar_buf_name') ? t:tagbar_buf_name : ''
        if (!empty(l:bufname) && bufwinnr(l:bufname) != winnr)
            let t:wintoggle_tagbar_done = 1
            horizontal wincmd =
            if !exists('t:winhidden')
                let t:winhidden = {}
            endif
            if bufwinnr(l:bufname) == -1
                let t:winhidden[l:bufname] = 1
            elseif exists('t:winhidden[l:bufname]')
                unlet t:winhidden[l:bufname]
            endif
        endif
    endif
endfun
" }}}


" ---- Functions for formatting hints highlights {{{1
" ----
fun init#formathints()
    if !exists("w:m1") || w:m1 == 0
        let w:m1 = matchadd('FormatHints', '\%>'.b:RightBorder.'v.\+', -1)
        let w:m2 = matchadd('FormatHints', '[\t]', -1)
        let w:m3 = matchadd('FormatHints', '[\t \r]\+$', -1)
    endif
endfun

fun init#formathints_hide()
    if exists("w:m1") && w:m1 > 0
        silent! call matchdelete(w:m1)
        silent! call matchdelete(w:m2)
        silent! call matchdelete(w:m3)
        let w:m1 = 0
        let w:m2 = 0
        let w:m3 = 0
    endif
endfun

fun init#update_right_border()
    let b:RightBorder =
                \ exists('b:RightBorderForce') ? b:RightBorderForce :
                \ (&textwidth > 0 ? &textwidth : g:RightBorder) |
    if exists("w:m1") && w:m1 > 0
        call init#formathints_hide()
        call init#formathints()
    endif
endfun
" }}}

