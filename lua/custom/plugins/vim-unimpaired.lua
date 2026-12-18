return {
  -- https://github.com/tpope/vim-unimpaired
  "tpope/vim-unimpaired",
  cmd = {
    "SopsDump",
    "SopsDecrypt",
    "SopsEncrypt",
  },
  keys = {
    -- { "yofh" },
    -- { "yofw" },
    -- { "yofx" },
    { "[<space>" },
    { "[A" },
    { "[a" },
    { "[B" },
    { "[b" },
    { "[D" },
    { "[E" },
    { "[e" },
    { "[F" },
    { "[L" },
    { "[l" },
    { "[n" },
    { "[Q" },
    { "[q" },
    { "[T" },
    { "[t" },
    { "[u" },
    { "[x" },
    { "[Y" },
    { "[y" },
    { "]<space>" },
    { "]A" },
    { "]a" },
    { "]B" },
    { "]b" },
    { "]D" },
    { "]E" },
    { "]e" },
    { "]F" },
    { "]L" },
    { "]l" },
    { "]n" },
    { "]Q" },
    { "]q" },
    { "]T" },
    { "]t" },
    { "]u" },
    { "]x" },
    { "]Y" },
    { "]y" },
    { "yo#" },
    { "yoC" },
    { "yoc" },
    { "yoD" },
    { "yod" },
    { "yoe" },
    { "yoF" },
    { "yof" },
    { "yog" },
    { "yoH" },
    { "yoh" },
    { "yoI" },
    { "yoi" },
    { "yok" },
    { "yol" },
    { "yoL" },
    { "yon" },
    { "yoq" },
    { "yor" },
    { "yor" },
    { "yos" },
    { "you" },
    { "yoW" },
    { "yow" },
    { "yox" },
    { "yoZ" },
    { "yoz" },
  },
  config = function()
    -- disable legacy mappings
    vim.keymap.set("n", "co", "<Nop>", {})
    vim.keymap.set("n", "=o", "<Nop>", {})

    vim.cmd([[
        command! -nargs=0 SopsDump :!sops --decrypt %
        command! -nargs=0 SopsDecrypt :!sops --decrypt --in-place %
        command! -nargs=0 SopsEncrypt :!sops --encrypt --in-place %

        function! Base64_encode(str) abort

          return luaeval('require("base64").enc(_A)', a:str)
        endfunction

        function! Base64_decode(str) abort
          return luaeval('require("base64").dec(_A)', a:str)
        endfunction

        function! Base64url_encode(str) abort
          return luaeval('require("base64").encurl(_A)', a:str)
        endfunction

        function! Base64url_decode(str) abort
          return luaeval('require("base64").decurl(_A)', a:str)
        endfunction

        call UnimpairedMapTransform('Base64_encode','[Y')
        call UnimpairedMapTransform('Base64_decode',']Y')
        call UnimpairedMapTransform('Base64url_encode','[U')
        call UnimpairedMapTransform('Base64url_decode',']U')
      ]])
    -- change configuration settings quickly
    vim.cmd([[
        function! Toggle_op2(op, op2, value)
            return a:value == eval('&'.a:op2) && eval('&'.a:op) ? 'no'.a:op : a:op
        endfunction

        function! Toggle_sequence(op, value)
            return strridx(eval('&'.a:op), a:value) == -1 ? a:op.'+='.a:value : a:op.'-='.a:value
        endfunction

        function! Toggle_value(op, value, default)
            return eval('&'.a:op) == a:default ? a:value : a:default
        endfunction

        " taken from unimpaired plugin
        function! Statusbump() abort
            let &l:readonly = &l:readonly
            return ''
        endfunction

        function! Toggle(op) abort
            call Statusbump()
            return eval('&'.a:op) ? 'no'.a:op : a:op
        endfunction

        function! Option_map(letter, option) abort
            exe 'nnoremap [o'.a:letter ':set '.a:option.'<C-R>=Statusbump()<CR><CR>'
            exe 'nnoremap ]o'.a:letter ':set no'.a:option.'<C-R>=Statusbump()<CR><CR>'
            exe 'nnoremap co'.a:letter ':set <C-R>=Toggle("'.a:option.'")<CR><CR>'
            exe 'nnoremap yo'.a:letter ':set <C-R>=Toggle("'.a:option.'")<CR><CR>'
        endfunction

        call Option_map('t', 'expandtab')
      ]])
    vim.keymap.set("n", "[D", ":diffoff!<CR>", { noremap = true })
    vim.keymap.set("n", "]D", ":diffoff!<CR>", { noremap = true })
    vim.keymap.set("n", "[E", ":SopsEncrypt<CR>", { noremap = true })
    vim.keymap.set("n", "]E", ":SopsDecrypt<CR>", { noremap = true })
    vim.keymap.set("n", "[F", ":FormatEnable<CR>", { noremap = true })
    vim.keymap.set("n", "]F", ":FormatDisable<CR>", { noremap = true })
    vim.keymap.set("n", "yo#", ":setlocal <C-R>=Toggle_sequence('fo', 'n')<CR><CR>", { noremap = true })
    vim.keymap.set("n", "yoq", ":setlocal <C-R>=Toggle_sequence('fo', 'tc')<CR><CR>", { noremap = true })
    vim.keymap.set("n", "yoD", ":setlocal <C-R>=&scrollbind ? 'noscrollbind' : 'scrollbind'<CR><CR>", { noremap = true })
    vim.keymap.set("n", "yog", ":setlocal complete-=kspell spelllang=de_de <C-R>=Toggle_op2('spell', 'spelllang', 'de_de')<CR><CR>", { noremap = true })
    vim.keymap.set("n", "yoe", ":setlocal complete+=kspell spelllang=en_us <C-R>=Toggle_op2('spell', 'spelllang', 'en_us')<CR><CR>", { noremap = true })
    vim.keymap.set("n", "yoR", ":setlocal complete+=kspell spelllang=fr <C-R>=Toggle_op2('spell', 'spelllang', 'fr')<CR><CR>", { noremap = true })
    vim.keymap.set("n", "yok", ":setlocal <C-R>=Toggle_sequence('complete',  'kspell')<CR><CR>", { noremap = true })
    vim.keymap.set("n", "yoW", ":vertical resize 50<Bar>setlocal winfixwidth<CR>", { noremap = true })
    vim.keymap.set("n", "yoH", ":resize 20<Bar>setlocal winfixheight<CR>", { noremap = true })
    vim.keymap.set("n", "yof", function()
      if vim.b[0].disable_autoformat == true then
        vim.print("formatting enabled globally")
        vim.cmd({ cmd = "FormatEnable" })
      else
        vim.print("formatting diabled for this buffer")
        vim.cmd({ cmd = "FormatDisable", bang = true })
      end
      vim.cmd({ cmd = "redrawstatus", bang = true })
    end, { noremap = true })
    vim.keymap.set("n", "yoF", function()
      if vim.g.disable_autoformat == true then
        vim.print("enable")
        vim.print("formatting enabled globally")
        vim.cmd({ cmd = "FormatEnable" })
      else
        vim.print("formatting disabled globally")
        vim.cmd({ cmd = "FormatDisable" })
      end
      vim.cmd({ cmd = "redrawstatus", bang = true })
    end, { noremap = true })
    vim.keymap.set("n", "yoL", ":setlocal foldcolumn=<C-R>=Toggle_value('foldcolumn', '0', 'auto')<CR><CR>", { noremap = true })
    -- vim.keymap.set("n", "yofh", ":setlocal <C-R>=&winfixheight ? 'nowinfixheight' : 'winfixheight'<CR><CR>", { noremap = true })
    -- vim.keymap.set("n", "yofw", ":setlocal <C-R>=&winfixwidth ? 'nowinfixwidth' : 'winfixwidth'<CR><CR>", { noremap = true })
    -- vim.keymap.set("n", "yofx", ":setlocal <C-R>=&winfixheight ? 'nowinfixheight nowinfixwidth' : 'winfixheight winfixwidth'<CR><CR>", { noremap = true })
    vim.keymap.set("n", "yoC", ":setlocal conceallevel=<C-R>=Toggle_value('conceallevel', 0, " .. vim.o.conceallevel .. ")<CR><CR>", { noremap = true })
    vim.keymap.set("n", "yoI", ":setlocal inccommand=<C-R>=Toggle_value('inccommand', '', '" .. vim.o.inccommand .. "')<CR><CR>", { noremap = true })
    vim.keymap.set("n", "yoz", ":setlocal scrolloff=<C-R>=Toggle_value('scrolloff', 999, " .. vim.o.scrolloff .. ")<CR><CR>", { noremap = true })
    vim.keymap.set("n", "yoZ", ":setlocal sidescrolloff=<C-R>=Toggle_value('sidescrolloff', 999, " .. vim.o.sidescrolloff .. ")<CR><CR>", { noremap = true })
  end,
}
