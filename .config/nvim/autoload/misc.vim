" vim: set fdm=marker fdl=0:

" ---- Functions for jumping to a tag under cursor in a split window {{{1
" ----
let s:TagPWinHeight = 16

fun misc#open_tag(tag)
    if empty(a:tag)
        return
    endif
    let exact_tag = '^'.a:tag.'$'
    let res = taglist(exact_tag)
    if empty(res)
        echohl WarningMsg
        echo "No tag '".a:tag."' found"
        echohl None
        return
    endif
    let same_buf = res[0]['filename'] == expand('%:p')
    let tagpwin_closed = 0
    if same_buf
        exe "tag ".exact_tag
        return
    elseif &tagfunc =~ 'lsp\.tagfunc'
        let lastwin = winnr('$')
        let curwin = winnr()
        let i = 1
        " close the tag window as the tag being searched may happen
        " irrelevant in its current buffer with LSP tagfunc
        while i <= lastwin
            let pwin = getwinvar(i, 'tagpwin')
            if pwin && i != curwin
                exe "close ".i
                let tagpwin_closed = 1
                break
            endif
            let i += 1
        endwhile
    endif
    let split = 's'
    let lastwin = winnr('$')
    let curwin = winnr()
    let i = 1
    let save_cursor = []
    while i <= lastwin
        let pwin = getwinvar(i, 'tagpwin')
        if pwin
            " move to the dedicated window: we can return then back if needed
            " (e.g. when user presses just Enter on a list of tags)
            if i != curwin
                exe i."wincmd w"
                let save_cursor = getpos('.')
            endif
            let split = ''
            break
        endif
        let i += 1
    endwhile
    " FIXME: in case of exception when executing command :(s)tag the cursor
    " may stay in the original window
    exe split."tag ".exact_tag
    if empty(split) && i != curwin
        " if we stay on same position then return to original window; a better
        " solution would be checking changes in tagstack but it seems to be
        " inaccessible from vim scripts
        if save_cursor == getpos('.')
            exe curwin."wincmd w"
        endif
    endif
    if split == 's' && (lastwin < winnr('$') || tagpwin_closed)
        exe s:TagPWinHeight."wincmd _"
        set winfixheight
        let w:tagpwin = 1
    endif
endfun

fun misc#close_tag_win()
    let lastwin = winnr('$')
    let curwin = winnr()
    let i = 1
    while i <= lastwin
        let pwin = getwinvar(i, 'tagpwin')
        if pwin
            if i != curwin
                if !has('nvim-0.12')
                    " treesitter-context fails to redraw correctly,
                    " so close and then open its window
                    lua require'treesitter-context'.close()
                endif
                exe "close ".i
                if !has('nvim-0.12')
                    lua require'treesitter-context'.open()
                endif
            else
                wincmd q
            endif
            break
        endif
        let i += 1
    endwhile
endfun
" }}}


" ---- Function to make rightmost window left to outline bar occupy all {{{1
" ---- vertical space
" ----
" --------------    --------------       --------------
" | a       |ob|    | a  | W  |ob|       | a  | W  |ob|
" |---------|  | OR |---------|  | === \ |----|    |  |
" | b  | W  |  |    | b       |  | === / | b  |    |  |
" |    |    |  |    |         |  |       |    |    |  |
" --------------    --------------       --------------
"
" --------------    --------------       --------------
" | a       |ob|    | W       |ob|       | a  | W  |ob|
" |---------|  | OR |---------|  | === \ |    |    |  |
" | W       |  |    | a       |  | === / |    |    |  |
" |         |  |    |         |  |       |    |    |  |
" --------------    --------------       --------------
"
fun misc#win_occupy_vert_space(altwinbufft)
    if !empty(a:altwinbufft) && a:altwinbufft == &ft
        return
    endif
    let curwin = winnr()
    wincmd l
    if !empty(a:altwinbufft) && a:altwinbufft != &ft
        exe curwin."wincmd w"
        return
    endif
    let altwinwidth = winwidth(0)
    exe curwin."wincmd w"
    wincmd L | wincmd h | wincmd L
    exe altwinwidth."wincmd |"
    wincmd h
    horizontal wincmd =
endfun
" }}}

