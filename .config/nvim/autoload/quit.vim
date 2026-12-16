" vim: set fdm=marker fdl=0:

" ---- Functions to close last ancillary buffers on quit {{{1
" ----
let s:quit_pre = 0
let s:quit_qf = 0
let s:closing_last_ancillary_buffers = 0

fun s:quit_pre_cancel(id)
    let s:quit_pre = 0
    let s:quit_qf = 0
endfun

fun quit#pre_hook()
    let s:quit_pre = 1
    let s:quit_qf = &filetype == 'qf'
    call timer_start(250, 's:quit_pre_cancel')
endfun

fun quit#close_last_ancillary_buffers()
    if !s:quit_pre || s:quit_qf || s:closing_last_ancillary_buffers
        return
    endif
    let s:closing_last_ancillary_buffers = 1
    let quit_all = 1
    let curbuf = bufnr()
    let bufs = tabpagebuflist(tabpagenr())
    for buf in bufs
        let ft = getbufvar(buf, '&filetype')
        if buf != curbuf && getbufvar(buf, '&buflisted') && ft != 'qf'
            let quit_all = 0
            break
        endif
    endfor
    if quit_all
        for buf in bufs
            let ft = getbufvar(buf, '&filetype')
            if buf != curbuf && (!getbufvar(buf, '&buflisted') &&
                        \ index([g:DashboardImpl, 'vim-plug'], ft) == -1 ||
                        \ ft == 'qf')
                exe 'bdelete '.buf
            endif
        endfor
    endif
    let s:closing_last_ancillary_buffers = 0
endfun
" }}}

