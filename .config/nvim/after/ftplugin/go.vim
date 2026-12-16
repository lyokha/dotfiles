 if g:FollowGoFormattingStyle
     setlocal noexpandtab
     setlocal tabstop=6 softtabstop=6 shiftwidth=6
     setlocal listchars=tab:\ \ ,trail:·,nbsp:⍽
     let b:RightBorderForce = 100
 else
     setlocal expandtab
     setlocal tabstop=8 softtabstop=4 shiftwidth=4
     setlocal listchars=tab:󰅂\ ,trail:·,nbsp:⍽
     let b:RightBorderForce = g:RightBorder
 endif

 if &colorcolumn =~ '^\d\+$'
     let &l:colorcolumn = b:RightBorderForce + 1
 endif

 nmap <silent> <buffer> g=
             \ :let g:FollowGoFormattingStyle = !g:FollowGoFormattingStyle
             \ <Bar> set filetype=go
             \ <Bar> call init#update_right_border()<CR>

