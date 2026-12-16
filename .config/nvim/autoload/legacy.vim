" vim: set fdm=marker fdl=0:

" ---- Tagbar settings {{{1
" ----
fun legacy#setup_tagbar()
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
endfun

fun legacy#open_tagbar(buf_enter)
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
    call init#wintoggle_cmd('call tagbar#autoopen(0)', '__Tagbar__*')
endfun
" }}}

