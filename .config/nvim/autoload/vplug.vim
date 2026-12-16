" vim: set fdm=marker fdl=0:

" ---- Helper functions for vim-plug {{{1
" ----
lua <<EOF
  _G.__initvim_ts_ensure_installed = function()
    local ensure_installed = {}
    for i, ft in ipairs(vim.g.ts_ensure_installed_ft) do
      ensure_installed[i] = vim.treesitter.language.get_lang(ft)
    end
    require'nvim-treesitter'.install(ensure_installed):wait(300000)
    require'nvim-treesitter'.update(ensure_installed, { summary = true })
  end
EOF

fun vplug#ts_update(...)
    if !a:0 || a:1 == 'new'
        call v:lua.__initvim_ts_ensure_installed()
    elseif a:1 == 'old'
        TSUpdate
        let mdhlscm = '/markdown/highlights.scm'
        let cfgq_mdhlscm = stdpath('config').'/queries'.mdhlscm
        let tsq_mdhlscm = g:plug_home.'/nvim-treesitter/queries'.mdhlscm
        call system('cp '.tsq_mdhlscm.' '.cfgq_mdhlscm)
        call system('sed -i ''/^(fenced_code_block$/,/^$/'.
                    \ '{s/^\((.*\)/\1 (#not-normalbuf? "")/;H;'.
                    \ '/^$/{x;s/(#not-\(normalbuf? "")\n\)/(#\1/;'.
                    \ 's/\s*(#set! conceal_lines[^)]*)//}}'' '.cfgq_mdhlscm)
    else
        lua vim.notify('the optional argument must be "old" or "new"',
                    \ vim.log.levels.ERROR, { title = 'ts#update()' })
    endif
endfun
" }}}

