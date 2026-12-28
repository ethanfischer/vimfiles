"start maximized
"au GUIEnter * simalt ~x

"tutorial followed for gvim setup https://www.youtube.com/watch?v=FuPFoVDdTtE&t=1458s
"source $HOME/vimfiles/vimrc

"FONT
"if has("gui_running")
"  if has("gui_gtk2")
"    set guifont=Inconsolata\ 12
"  elseif has("gui_macvim")
"    set guifont=Menlo\ Regular:h14
"  elseif has("gui_win32")
"    set guifont=Consolas:h11:cANSI
"  endif
"endif

""VIM PLUG setup https://github.com/junegunn/vim-plug
" Specify a directory for plugins
" - For Neovim: stdpath('data') . '/plugged'
" - Avoid using standard Vim directory names like 'plugin'
call plug#begin('~/vimfiles/plugged')

" Shorthand notation; fetches https://github.com/junegunn/vim-easy-align
Plug 'junegunn/vim-easy-align'

" Plugins recommended by ThePrimeagen:https://www.youtube.com/watch?v=n9k9scbTuvQ&t=735s
" Color Scheme
Plug 'morhetz/gruvbox'
Plug 'srcery-colors/srcery-vim'
Plug 'jremmen/vim-ripgrep'
Plug 'tpope/vim-fugitive'
Plug 'tpope/vim-surround'
Plug 'vim-utils/vim-man'
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'
Plug 'scrooloose/nerdtree'
Plug 'liuchengxu/vim-which-key'
Plug 'tpope/vim-commentary'
Plug 'andrewradev/sideways.vim'
Plug 'neoclide/coc.nvim', {'branch': 'release'}
Plug 'bling/vim-airline'
Plug 'pedrohdz/vim-yaml-folds'
"Plug 'sagarrakshe/toggle-bool'
Plug 'ThePrimeagen/vim-be-good'
"Plug 'dense-analysis/ale'
Plug 'ptzz/lf.vim'
Plug 'voldikss/vim-floaterm'
Plug 'jkramer/vim-checkbox'
Plug 'machakann/vim-highlightedyank'
Plug 'jbyuki/quickmath.nvim'
Plug 'neovim/nvim-lspconfig'
Plug 'simrat39/rust-tools.nvim'
Plug 'hrsh7th/nvim-cmp'
Plug 'hrsh7th/cmp-nvim-lsp'
Plug 'windwp/nvim-autopairs'


" Initialize plugin system
call plug#end()

colorscheme gruvbox

" Diagnostics: a squiggle in a clear color, as in VS Code (Ghostty draws a colored undercurl)
function! s:DiagnosticSquiggles()
  hi DiagnosticError guifg=#ff3030 ctermfg=196
  hi DiagnosticWarn guifg=#e5b000 ctermfg=178
  hi DiagnosticUnderlineError gui=undercurl cterm=undercurl guisp=#ff3030
  hi DiagnosticUnderlineWarn gui=undercurl cterm=undercurl guisp=#e5b000
  hi DiagnosticUnderlineInfo gui=undercurl cterm=undercurl guisp=#3fa0ff
  hi DiagnosticUnderlineHint gui=undercurl cterm=undercurl guisp=#909090
  " A method or property, from the language server: normal text. Without this, the syntax file colors names like
  " slice, every and apply as built-in JavaScript methods (red), also when they are Strudel methods
  hi link @lsp.type.member Normal
  " Keywords (return, if, else) in a soft red (gruvbox-material), so they do not look like errors.
  " Errors, warnings and deleted lines in diffs keep the bright gruvbox red.
  " Errors, warnings and deleted lines in diffs stay red.
lua << LUAEOF
  for name, hl in pairs(vim.api.nvim_get_hl(0, {})) do
    local red = hl.link == 'GruvboxRed' or hl.link == 'GruvboxRedBold'
    local problem = name:find('Err') or name:find('Warn') or name:find('[Dd]iff') or name:find('Delete')
      or name:find('Removed') or name:find('git') or name:find('Discarded') or name:find('NoEntries')
      or name:find('ToggleOff') or name:find('Coc') or name:find('Syntastic') or name:find('ALE')
    if red and not problem then vim.api.nvim_set_hl(0, name, { fg = '#ea6962', ctermfg = 167 }) end
  end
LUAEOF
endfunction
autocmd ColorScheme * call s:DiagnosticSquiggles()
call s:DiagnosticSquiggles()

set background=dark

set guioptions-=m "remove menu bar
set guioptions-=T "remove toolbar
set guioptions-=e "remove tab pages
set guioptions-=r "remove right scrollbar
set guioptions-=R "remove right scrollbar
set guioptions-=l "remove left scrollbar
set guioptions-=L "remove left scrollbar

"nvim specific keybindings:
nnoremap <leader>sp :edit!~/Documents/Notes/ScratchPad.txt<CR>
nnoremap <leader>smxg :NERDTree ~/repos/ics/InContext.SMXGo<CR>    
"nnoremap <leader>ics :NERDTree C:\Users\ethan.fischer\GitProjects\ICS<CR>    

" specific keybindings
nnoremap <silent><leader>nt :NERDTreeFind<CR>
nnoremap <silent><leader> :WhichKey '<Space>'<CR>
"nnoremap <c-l> :SidewaysRight<CR>
"nnoremap <c-h> :SidewaysLeft<CR>
"nmap gd <Plug>(coc-definition)
"nmap <silent> gi <Plug>(coc-implementation)
"nmap <silent> gr <Plug>(coc-references)

"toggle bool
"noremap <c-a> :ToggleBool<CR>

"checkbox
"default is leader tt
nnoremap <leader><enter> :ToggleCB<CR>


set statusline^=%{coc#status()}
let g:airline_section_z = ''
let g:airline_section_y = ''
let g:airline_section_warning=""


"Autocomplete mappings inspired by this link but slightly tweaked to my liking
"https://github.com/hrsh7th/nvim-compe/issues/141
inoremap <silent><expr> <TAB> pumvisible() ? "\<C-n><C-y>" : "\<TAB>" 
inoremap <expr> <Esc> pumvisible() ? "\<C-e>" : "\<Esc>"
inoremap <expr> <C-j> pumvisible() ? "\<C-n>" : "\<Down>"
inoremap <expr> <C-k> pumvisible() ? "\<C-p>" : "\<Up>"
inoremap <expr> <enter> pumvisible() ? "\<C-y>" : "\<Enter>"

" Comment (<C-k><C-c>) and uncomment (<C-k><C-u>) with vim-commentary, like Rider. Both toggle the comment.
nmap <C-k><C-c> gcc
xmap <C-k><C-c> gc
nmap <C-k><C-u> gcu
xmap <C-k><C-u> gc


"let g:lf_replace_netrw = 1 " Open lf when vim opens a directory

"execute current file from shell (make sure to :cd %/.. first)
"nnoremap <F5> :!%<CR>
nnoremap <F5> :!cargo run<CR>

" Go back (like Visual Studio Ctrl+-)
nnoremap <C--> <C-o>
" Alternative if Ctrl+- doesn't work in your terminal
nnoremap <C-_> <C-o>

" set highlight to whatever amount of ms
let g:highlightedyank_highlight_duration = 500

lua << EOF
vim.lsp.set_log_level("debug")

local on_attach = function(client, bufnr)
  local function buf_set_keymap(...) vim.api.nvim_buf_set_keymap(bufnr, ...) end
  local opts = { noremap=true, silent=true }

  -- Keybindings for LSP actions
  buf_set_keymap('n', 'gD', '<cmd>lua vim.lsp.buf.declaration()<CR>', opts)
  buf_set_keymap('n', '<F12>', '<cmd>lua vim.lsp.buf.definition()<CR>', opts)
  buf_set_keymap('n', '<c-k><c-i>', '<cmd>lua vim.lsp.buf.hover()<CR>', opts)
  -- The terminal sends Ctrl+F12 as F36
  buf_set_keymap('n', '<F36>', '<cmd>lua vim.lsp.buf.implementation()<CR>', opts)
  buf_set_keymap('i', '<C-S-Space>', '<cmd>lua vim.lsp.buf.signature_help()<CR>', opts)
  buf_set_keymap('n', '<space>wa', '<cmd>lua vim.lsp.buf.add_workspace_folder()<CR>', opts)
  buf_set_keymap('n', '<space>wr', '<cmd>lua vim.lsp.buf.remove_workspace_folder()<CR>', opts)
  buf_set_keymap('n', '<space>wl', '<cmd>lua print(vim.inspect(vim.lsp.buf.list_workspace_folders()))<CR>', opts)
  buf_set_keymap('n', '<space>D', '<cmd>lua vim.lsp.buf.type_definition()<CR>', opts)
  buf_set_keymap('n', '<F2>', '<cmd>lua vim.lsp.buf.rename()<CR>', opts)
  buf_set_keymap('n', '<C-.>', '<cmd>lua vim.lsp.buf.code_action()<CR>', opts)
  buf_set_keymap('n', 'gr', '<cmd>lua vim.lsp.buf.references()<CR>', opts)
  -- Find all references, but not the declaration. One reference: go directly to it. The terminal sends Shift+F12 as F24
  vim.keymap.set('n', '<F24>', function()
    vim.lsp.buf.references({ includeDeclaration = false }, {
      on_list = function(list)
        vim.fn.setqflist({}, ' ', list)
        if #list.items == 1 then
          vim.cmd("normal! m'") -- Ctrl+O goes back
          vim.cmd('silent cfirst') -- without "silent", nvim can stop at "Press ENTER"
        else
          vim.cmd('botright copen')
        end
      end,
    })
  end, { buffer = bufnr, silent = true })
  -- Updated diagnostic API calls for Neovim 0.11+
  buf_set_keymap('n', '<space>e', '<cmd>lua vim.diagnostic.open_float()<CR>', opts)
  buf_set_keymap('n', '[d', '<cmd>lua vim.diagnostic.goto_prev()<CR>', opts)
  buf_set_keymap('n', ']d', '<cmd>lua vim.diagnostic.goto_next()<CR>', opts)
  --buf_set_keymap('n', '<space>q', '<cmd>lua vim.diagnostic.setloclist()<CR>', opts)
  buf_set_keymap('n', '<space>f', '<cmd>lua vim.lsp.buf.format()<CR>', opts)
end

vim.lsp.config.rust_analyzer = {
  cmd = { 'rust-analyzer' },
  filetypes = { 'rust' },
  root_markers = { 'Cargo.toml' },
  settings = {
    ["rust-analyzer"] = {}
  }
}

vim.lsp.enable('rust_analyzer')

vim.lsp.config.pyright = {
  cmd = { 'pyright-langserver', '--stdio' },
  filetypes = { 'python' },
  root_markers = { 'pyproject.toml', 'setup.py', 'setup.cfg', 'requirements.txt', 'Pipfile' },
  settings = {
    python = {
      analysis = {
        autoSearchPaths = true,
        useLibraryCodeForTypes = true,
        diagnosticMode = "openFilesOnly",
        typeCheckingMode = "basic"
      }
    }
  }
}

vim.lsp.enable('pyright')

-- JavaScript and TypeScript. typescript-language-server (npm i -g) with TypeScript 6
-- (npm i --prefix ~/.local/share/typescript6 typescript@6), because the server in TypeScript 7 does not have all the
-- quick fixes yet, for example "Add missing function declaration". In ~/Music/strudel, tsconfig.json adds strudel.d.ts
vim.lsp.config.ts_ls = {
  cmd = { 'typescript-language-server', '--stdio' },
  filetypes = { 'javascript', 'javascriptreact', 'typescript', 'typescriptreact' },
  root_markers = { 'tsconfig.json', 'jsconfig.json', 'package.json', '.git' },
  init_options = { tsserver = { path = vim.fn.expand('~/.local/share/typescript6/node_modules/typescript/lib') } },
}

vim.lsp.enable('ts_ls')

vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(args)
    on_attach(vim.lsp.get_client_by_id(args.data.client_id), args.buf)
  end,
})

local cmp = require'cmp'
cmp.setup {
  mapping = {
    ['<CR>'] = cmp.mapping.confirm({ select = true }),
    ['<C-n>'] = cmp.mapping.select_next_item(),
    ['<C-p>'] = cmp.mapping.select_prev_item(),
  },
  sources = {
    { name = 'nvim_lsp' }
  },
}

-- Auto-closing brackets and quotes, as in VS Code: { puts } after the cursor, and Enter between them puts the
-- cursor on an indented line with } below
require('nvim-autopairs').setup({})

-- Preview image URL under cursor in a float (Kitty graphics protocol, in memory only).
-- It closes after 15 s and opens at most once every 10 minutes (SHOW_MS, COOLDOWN_MS in the module).
local url_image_preview = dofile(vim.fn.expand('~/vimfiles/lua/url_image_preview.lua'))
vim.keymap.set('n', '<leader>ip', function()
  vim.cmd('RandLine')
  -- width/height: start size as part of the editor (0 < n <= 1). While open: + or = zooms in 10%, - zooms out
  url_image_preview.preview({ width = 1, height = 1 })
end, { desc = 'Preview image URL under cursor' })

EOF
