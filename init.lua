
vim.opt.runtimepath:append({"/nix/store/pj4f63pfx42kd3a25shixvbpb5sq3fn4-treesitter-queries-extends"})




-- SECTION: theme

-- Catppuccin theme
require('catppuccin').setup {
  flavour = "mocha",
  transparent_background = true,
  float = {
    transparent = true,
  },
  term_colors = true,
  auto_integrations = false,
  integrations = {
    nvimtree = {
      enabled = true,
      transparent_panel = true,
      show_root = true,
    },

    hop = true,
    gitsigns = true,
    telescope = true,
    treesitter = true,
    treesitter_context = true,
    ts_rainbow = true,
    fidget = true,
    alpha = true,
    leap = true,
    lsp_saga = true,
    markdown = true,
    noice = true,
    notify = true, -- nvim-notify
    which_key = true,
    navic = {
      enabled = true,
      custom_bg = "NONE", -- "lualine" will set background to mantle
    },
  },
}
-- setup must be called before loading
vim.cmd.colorscheme "catppuccin"




-- SECTION: filetype
vim.filetype.add({})


-- SECTION: globalsScript
vim.g.editorconfig = true
vim.g.mapleader = " "
vim.g.maplocalleader = ","


-- SECTION: basic








vim.o.smartcase = false
vim.o.ignorecase = false



-- SECTION: optionsScript
vim.opt.autoindent = true
vim.opt.backup = false
vim.opt.clipboard = "unnamedplus"
vim.opt.cmdheight = 1
vim.opt.cursorlineopt = "line"
vim.opt.encoding = "utf-8"
vim.opt.errorbells = false
vim.opt.expandtab = true
vim.opt.hidden = true
vim.opt.mouse = "nvi"
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.shiftwidth = 2
vim.opt.signcolumn = "yes"
vim.opt.smartindent = true
vim.opt.softtabstop = 2
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.swapfile = false
vim.opt.tabstop = 2
vim.opt.termguicolors = true
vim.opt.tm = 500
vim.opt.updatetime = 300
vim.opt.visualbell = false
vim.opt.wrap = false
vim.opt.writebackup = false


-- SECTION: lazyConfigs
require('lz.n').load({{"cmp-buffer",
["after"] = function()
  
  
  local path = vim.fn.globpath(vim.o.packpath, 'pack/*/opt/cmp-buffer')
require("rtp_nvim").source_after_plugin_dir(path)

end
,
["lazy"] = true},
{"cmp-nvim-lsp",
["after"] = function()
  
  
  local path = vim.fn.globpath(vim.o.packpath, 'pack/*/opt/cmp-nvim-lsp')
require("rtp_nvim").source_after_plugin_dir(path)

end
,
["lazy"] = true},
{"cmp-path",
["after"] = function()
  
  
  local path = vim.fn.globpath(vim.o.packpath, 'pack/*/opt/cmp-path')
require("rtp_nvim").source_after_plugin_dir(path)

end
,
["lazy"] = true},
{"cmp-treesitter",
["after"] = function()
  
  
  local path = vim.fn.globpath(vim.o.packpath, 'pack/*/opt/cmp-treesitter')
require("rtp_nvim").source_after_plugin_dir(path)

end
,
["lazy"] = true},
{"conform-nvim",
["after"] = function()
  
  require("conform").setup({["default_format_opts"] = {["lsp_format"] = "fallback"},
["format_after_save"] = function()
  if vim.b.nvf_format_save == nil and not vim.g.nvf_format_save then
    return
  elseif vim.b.nvf_format_save == false then
    return
  else
    return {["lsp_format"] = "fallback"}
  end
end
,
["format_on_save"] = function()
  if vim.b.nvf_format_save == nil and not vim.g.nvf_format_save then
    return
  elseif vim.b.nvf_format_save == false then
    return
  else
    return {lsp_format = "fallback", timeout_ms = 500}
  end
end
,
["formatters"] = {["alejandra"] = {["command"] = "/nix/store/6bd1cqrm91wx8a91n9741qm2z7n59q62-alejandra-4.1.0/bin/alejandra"},
["ruff"] = {["args"] = function(self, ctx)
  local style = vim.bo[ctx.buf].expandtab and "'space'" or "'tab'"

  return {
    "format",
    "--config", "indent-width = " .. vim.bo[ctx.buf].shiftwidth,
    "--config", "format.indent-style = " .. style,
    "--force-exclude",
    "--stdin-filename", "$FILENAME",
    "-"
  }
end
,
["command"] = "/nix/store/fn7qgb196c5qkxcvblykdma94qczfvfw-ruff-0.17.4/bin/ruff",
["range_args"] = function(self, ctx)
  local style = vim.bo[ctx.buf].expandtab and "'space'" or "'tab'"

  return {
    "format",
    "--config", "indent-width = " .. vim.bo[ctx.buf].shiftwidth,
    "--config", "format.indent-style = " .. style,
    "--force-exclude",
    "--range", string.format(
      "%d:%d-%d:%d",
      ctx.range.start[1],
      ctx.range.start[2] + 1,
      ctx.range["end"][1],
      ctx.range["end"][2] + 1
    ),
    "--stdin-filename", "$FILENAME",
    "-",
  }
end
,
["stdin"] = true}},
["formatters_by_ft"] = {["nix"] = {"alejandra"},
["python"] = {"ruff"}}})
  
end
,
["cmd"] = {"ConformInfo"},
["event"] = {{["event"] = "User",
["pattern"] = "LazyFile"}}},
{"crates-nvim",
["after"] = function()
  
  require("crates").setup({["completion"] = {["crates"] = {["enabled"] = true,
["max_results"] = 8,
["min_chars"] = 3}},
["lsp"] = {["actions"] = true,
["completion"] = true,
["enabled"] = true,
["hover"] = true}})
  
end
,
["event"] = {{["event"] = "BufRead",
["pattern"] = "Cargo.toml"}}},
{"nvim-cmp",
["after"] = function()
  
  
  
local cmp = require("cmp")

local kinds = require("cmp.types").lsp.CompletionItemKind
local deprio = function(kind)
  return function(e1, e2)
    if e1:get_kind() == kind then
      return false
    end
    if e2:get_kind() == kind then
      return true
    end
    return nil
  end
end

cmp.setup({["completion"] = {["completeopt"] = "menu,menuone,noinsert"},
["formatting"] = {["format"] = function(entry, vim_item)
  vim_item.menu = ({["nvim_lsp"] = "[LSP]",
["treesitter"] = "[Treesitter]"})[entry.source.name]
  return vim_item
end
},
["mapping"] = {["<C-Space>"] = cmp.mapping.complete(),
["<C-d>"] = cmp.mapping.scroll_docs(-4),
["<C-e>"] = cmp.mapping.abort(),
["<C-f>"] = cmp.mapping.scroll_docs(4),
["<CR>"] = cmp.mapping.confirm({ select = true }),
["<S-Tab>"] = cmp.mapping(function(fallback)
  if cmp.visible() then
    cmp.select_prev_item()
    
  else
    fallback()
  end
end)
,
["<Tab>"] = cmp.mapping(function(fallback)
  local has_words_before = function()
    local line, col = unpack(vim.api.nvim_win_get_cursor(0))
    return col ~= 0 and vim.api.nvim_buf_get_lines(0, line - 1, line, true)[1]:sub(col, col):match("%s") == nil
  end

  if cmp.visible() then
    cmp.select_next_item()
    
  elseif has_words_before() then
    cmp.complete()
  else
    fallback()
  end
end)
},
["sorting"] = {["comparators"] = {deprio(kinds.Text),
deprio(kinds.Snippet),
cmp.config.compare.offset,
cmp.config.compare.exact,
cmp.config.compare.score,
cmp.config.compare.kind,
cmp.config.compare.length,
cmp.config.compare.sort_text}},
["sources"] = {{["name"] = "nvim_lsp"},
{["name"] = "treesitter"}}})

require('lz.n').trigger_load("cmp-buffer")
require('lz.n').trigger_load("cmp-path")
require('lz.n').trigger_load("cmp-treesitter")
require('lz.n').trigger_load("cmp-nvim-lsp")

end
,
["event"] = {"InsertEnter",
"CmdlineEnter"}},
{"telescope",
["after"] = function()
  
  require("telescope").setup({["defaults"] = {["color_devicons"] = false,
["entry_prefix"] = "  ",
["extensions"] = {},
["file_ignore_patterns"] = {"node_modules",
"%.git/",
"dist/",
"build/",
"target/",
"result/"},
["initial_mode"] = "insert",
["layout_config"] = {["height"] = 0.800000,
["horizontal"] = {["preview_width"] = 0.550000,
["prompt_position"] = "top"},
["preview_cutoff"] = 120,
["vertical"] = {["mirror"] = false},
["width"] = 0.800000},
["layout_strategy"] = "horizontal",
["path_display"] = {"absolute"},
["pickers"] = {["find_command"] = {"/nix/store/jc2wy5cycb0jal6zmsnv9s5w9y6vg05g-fd-10.5.2/bin/fd"}},
["prompt_prefix"] = "     ",
["selection_caret"] = "  ",
["selection_strategy"] = "reset",
["set_env"] = {["COLORTERM"] = "truecolor"},
["sorting_strategy"] = "ascending",
["vimgrep_arguments"] = {"/nix/store/y6aiwsx3n0z6nnbg0bcmg3dz9va2sd5p-ripgrep-15.2.0/bin/rg",
"--color=never",
"--no-heading",
"--with-filename",
"--line-number",
"--column",
"--smart-case",
"--hidden",
"--no-ignore"},
["winblend"] = 0},
["pickers"] = {["find_files"] = {["find_command"] = {"/nix/store/jc2wy5cycb0jal6zmsnv9s5w9y6vg05g-fd-10.5.2/bin/fd",
"--type=file"}}}})
  local telescope = require("telescope")





end
,
["before"] = function()
  vim.g.loaded_telescope = nil

end
,
["cmd"] = {"Telescope"},
["keys"] = {{"<leader>ff",
"<cmd>Telescope find_files<CR>",
["desc"] = "Find files [Telescope]",
["expr"] = false,
["mode"] = "n",
["noremap"] = true,
["nowait"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false},
{"<leader>fg",
"<cmd>Telescope live_grep<CR>",
["desc"] = "Live grep [Telescope]",
["expr"] = false,
["mode"] = "n",
["noremap"] = true,
["nowait"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false},
{"<leader>fb",
"<cmd>Telescope buffers<CR>",
["desc"] = "Buffers [Telescope]",
["expr"] = false,
["mode"] = "n",
["noremap"] = true,
["nowait"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false},
{"<leader>fh",
"<cmd>Telescope help_tags<CR>",
["desc"] = "Help tags [Telescope]",
["expr"] = false,
["mode"] = "n",
["noremap"] = true,
["nowait"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false},
{"<leader>ft",
"<cmd>Telescope<CR>",
["desc"] = "Open [Telescope]",
["expr"] = false,
["mode"] = "n",
["noremap"] = true,
["nowait"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false},
{"<leader>fr",
"<cmd>Telescope resume<CR>",
["desc"] = "Resume (previous search) [Telescope]",
["expr"] = false,
["mode"] = "n",
["noremap"] = true,
["nowait"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false},
{"<leader>fvf",
"<cmd>Telescope git_files<CR>",
["desc"] = "Git files [Telescope]",
["expr"] = false,
["mode"] = "n",
["noremap"] = true,
["nowait"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false},
{"<leader>fvcw",
"<cmd>Telescope git_commits<CR>",
["desc"] = "Git commits [Telescope]",
["expr"] = false,
["mode"] = "n",
["noremap"] = true,
["nowait"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false},
{"<leader>fvcb",
"<cmd>Telescope git_bcommits<CR>",
["desc"] = "Git buffer commits [Telescope]",
["expr"] = false,
["mode"] = "n",
["noremap"] = true,
["nowait"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false},
{"<leader>fvb",
"<cmd>Telescope git_branches<CR>",
["desc"] = "Git branches [Telescope]",
["expr"] = false,
["mode"] = "n",
["noremap"] = true,
["nowait"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false},
{"<leader>fvs",
"<cmd>Telescope git_status<CR>",
["desc"] = "Git status [Telescope]",
["expr"] = false,
["mode"] = "n",
["noremap"] = true,
["nowait"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false},
{"<leader>fvx",
"<cmd>Telescope git_stash<CR>",
["desc"] = "Git stash [Telescope]",
["expr"] = false,
["mode"] = "n",
["noremap"] = true,
["nowait"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false},
{"<leader>flsb",
"<cmd>Telescope lsp_document_symbols<CR>",
["desc"] = "LSP Document Symbols [Telescope]",
["expr"] = false,
["mode"] = "n",
["noremap"] = true,
["nowait"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false},
{"<leader>flsw",
"<cmd>Telescope lsp_workspace_symbols<CR>",
["desc"] = "LSP Workspace Symbols [Telescope]",
["expr"] = false,
["mode"] = "n",
["noremap"] = true,
["nowait"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false},
{"<leader>flr",
"<cmd>Telescope lsp_references<CR>",
["desc"] = "LSP References [Telescope]",
["expr"] = false,
["mode"] = "n",
["noremap"] = true,
["nowait"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false},
{"<leader>fli",
"<cmd>Telescope lsp_implementations<CR>",
["desc"] = "LSP Implementations [Telescope]",
["expr"] = false,
["mode"] = "n",
["noremap"] = true,
["nowait"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false},
{"<leader>flD",
"<cmd>Telescope lsp_definitions<CR>",
["desc"] = "LSP Definitions [Telescope]",
["expr"] = false,
["mode"] = "n",
["noremap"] = true,
["nowait"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false},
{"<leader>flt",
"<cmd>Telescope lsp_type_definitions<CR>",
["desc"] = "LSP Type Definitions [Telescope]",
["expr"] = false,
["mode"] = "n",
["noremap"] = true,
["nowait"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false},
{"<leader>fld",
"<cmd>Telescope diagnostics<CR>",
["desc"] = "Diagnostics [Telescope]",
["expr"] = false,
["mode"] = "n",
["noremap"] = true,
["nowait"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false},
{"<leader>fs",
"<cmd>Telescope treesitter<CR>",
["desc"] = "Treesitter [Telescope]",
["expr"] = false,
["mode"] = "n",
["noremap"] = true,
["nowait"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false}}}})
require('lzn-auto-require').enable()


-- SECTION: pluginConfigs
-- SECTION: lsp-setup
vim.g.nvf_format_save = true;

local attach_keymaps = function(client, bufnr)
  vim.keymap.set('n', "<leader>lgD", vim.lsp.buf.declaration, {buffer=bufnr, noremap=true, silent=true, desc="Go to declaration [LSP]"})
  vim.keymap.set('n', "<leader>lgd", vim.lsp.buf.definition, {buffer=bufnr, noremap=true, silent=true, desc="Go to definition [LSP]"})
  vim.keymap.set('n', "<leader>lgt", vim.lsp.buf.type_definition, {buffer=bufnr, noremap=true, silent=true, desc="Go to type [LSP]"})
  vim.keymap.set('n', "<leader>lgi", vim.lsp.buf.implementation, {buffer=bufnr, noremap=true, silent=true, desc="List implementations [LSP]"})
  vim.keymap.set('n', "<leader>lgr", vim.lsp.buf.references, {buffer=bufnr, noremap=true, silent=true, desc="List references [LSP]"})
  vim.keymap.set('n', "<leader>lgn", function()
  vim.diagnostic.jump({
    count = 1,
    on_jump = function(_, bufnr)
      vim.diagnostic.open_float({
        scope = "cursor",
        bufnr = bufnr,
        focus = false,
      })
    end,
  })
end
, {buffer=bufnr, noremap=true, silent=true, desc="Go to next diagnostic [LSP]"})
  vim.keymap.set('n', "<leader>lgp", function()
  vim.diagnostic.jump({
    count = -1,
    on_jump = function(_, bufnr)
      vim.diagnostic.open_float({
        scope = "cursor",
        bufnr = bufnr,
        focus = false,
      })
    end,
  })
end
, {buffer=bufnr, noremap=true, silent=true, desc="Go to previous diagnostic [LSP]"})
  vim.keymap.set('n', "<leader>le", vim.diagnostic.open_float, {buffer=bufnr, noremap=true, silent=true, desc="Open diagnostic float [LSP]"})
  vim.keymap.set('n', "<leader>lH", vim.lsp.buf.document_highlight, {buffer=bufnr, noremap=true, silent=true, desc="Document highlight [LSP]"})
  vim.keymap.set('n', "<leader>lS", vim.lsp.buf.document_symbol, {buffer=bufnr, noremap=true, silent=true, desc="List document symbols [LSP]"})
  vim.keymap.set('n', "<leader>lwa", vim.lsp.buf.add_workspace_folder, {buffer=bufnr, noremap=true, silent=true, desc="Add workspace folder [LSP]"})
  vim.keymap.set('n', "<leader>lwr", vim.lsp.buf.remove_workspace_folder, {buffer=bufnr, noremap=true, silent=true, desc="Remove workspace folder [LSP]"})
  vim.keymap.set('n', "<leader>lwl", function() vim.notify(vim.inspect(vim.lsp.buf.list_workspace_folders())) end, {buffer=bufnr, noremap=true, silent=true, desc="List workspace folders [LSP]"})
  vim.keymap.set('n', "<leader>lws", vim.lsp.buf.workspace_symbol, {buffer=bufnr, noremap=true, silent=true, desc="List workspace symbols [LSP]"})
  vim.keymap.set('n', "<leader>lh", vim.lsp.buf.hover, {buffer=bufnr, noremap=true, silent=true, desc="Trigger hover [LSP]"})
  vim.keymap.set('n', "<leader>ls", vim.lsp.buf.signature_help, {buffer=bufnr, noremap=true, silent=true, desc="Signature help [LSP]"})
  vim.keymap.set('n', "<leader>ln", vim.lsp.buf.rename, {buffer=bufnr, noremap=true, silent=true, desc="Rename symbol [LSP]"})
  vim.keymap.set('n', "<leader>la", vim.lsp.buf.code_action, {buffer=bufnr, noremap=true, silent=true, desc="Code action [LSP]"})
  vim.keymap.set('n', "<leader>lf", function() require('conform').format({ lsp_format = 'fallback' }) end, {buffer=bufnr, noremap=true, silent=true, desc="Format [LSP]"})
  vim.keymap.set('n', "<leader>ltf", function()
  if vim.b.nvf_format_save == nil then
    vim.b.nvf_format_save = not vim.g.nvf_format_save
  else
    vim.b.nvf_format_save = not vim.b.nvf_format_save
  end
end
, {buffer=bufnr, noremap=true, silent=true, desc="Toggle format on save [LSP]"})
end

default_on_attach = function(client, bufnr)
  attach_keymaps(client, bufnr)
end

local capabilities = vim.lsp.protocol.make_client_capabilities()
-- TODO(horriblename): migrate to vim.lsp.config['*']
-- HACK: copied from cmp-nvim-lsp. If we ever lazy load lspconfig we
-- should re-evaluate whether we can just use `default_capabilities`
capabilities = {
  textDocument = {
    completion = {
      dynamicRegistration = false,
      completionItem = {
        snippetSupport = true,
        commitCharactersSupport = true,
        deprecatedSupport = true,
        preselectSupport = true,
        tagSupport = {
          valueSet = {
            1, -- Deprecated
          }
        },
        insertReplaceSupport = true,
        resolveSupport = {
          properties = {
            "documentation",
            "detail",
            "additionalTextEdits",
            "sortText",
            "filterText",
            "insertText",
            "textEdit",
            "insertTextFormat",
            "insertTextMode",
          },
        },
        insertTextModeSupport = {
          valueSet = {
            1, -- asIs
            2, -- adjustIndentation
          }
        },
        labelDetailsSupport = true,
      },
      contextSupport = true,
      insertTextMode = 1,
      completionList = {
        itemDefaults = {
          'commitCharacters',
          'editRange',
          'insertTextFormat',
          'insertTextMode',
          'data',
        }
      }
    },
  },
}





-- SECTION: lualine
local lualine = require('lualine')
lualine.setup {["extensions"] = {},
["inactive_sections"] = {["lualine_a"] = {},
["lualine_b"] = {},
["lualine_c"] = {"filename"},
["lualine_x"] = {"location"},
["lualine_y"] = {},
["lualine_z"] = {}},
["sections"] = {["lualine_a"] = {{"mode",
["icons_enabled"] = true,
["separator"] = {["left"] = "▎",
["right"] = ""}},
{"",
["draw_empty"] = true,
["separator"] = {["left"] = "",
["right"] = ""}}},
["lualine_b"] = {{"filetype",
["colored"] = true,
["icon"] = {["align"] = "left"},
["icon_only"] = true},
{"filename",
["separator"] = {["right"] = ""},
["symbols"] = {["modified"] = " ",
["readonly"] = " "}},
{"",
["draw_empty"] = true,
["separator"] = {["left"] = "",
["right"] = ""}}},
["lualine_c"] = {{"diff",
["colored"] = false,
["diff_color"] = {["added"] = "DiffAdd",
["modified"] = "DiffChange",
["removed"] = "DiffDelete"},
["separator"] = {["right"] = ""},
["symbols"] = {["added"] = "+",
["modified"] = "~",
["removed"] = "-"}}},
["lualine_x"] = {{
  -- Lsp server name
  function()
    local buf_ft = vim.bo.filetype
    local excluded_buf_ft = { toggleterm = true, NvimTree = true, ["neo-tree"] = true, TelescopePrompt = true }

    if excluded_buf_ft[buf_ft] then
      return ""
      end

    local bufnr = vim.api.nvim_get_current_buf()
    local clients = vim.lsp.get_clients({ bufnr = bufnr })

    if vim.tbl_isempty(clients) then
      return "No Active LSP"
    end

    local active_clients = {}
    for _, client in ipairs(clients) do
      table.insert(active_clients, client.name)
    end

    return table.concat(active_clients, ", ")
  end,
  icon = " ",
  separator = {left = ""},
}
,
{"diagnostics",
["always_visible"] = false,
["colored"] = true,
["diagnostics_color"] = {["color_error"] = {["fg"] = "red"},
["color_info"] = {["fg"] = "cyan"},
["color_warn"] = {["fg"] = "yellow"}},
["sources"] = {"nvim_lsp",
"nvim_diagnostic",
"vim_lsp",
"coc"},
["symbols"] = {["error"] = "󰅙  ",
["hint"] = "󰌵 ",
["info"] = "  ",
["warn"] = "  "},
["update_in_insert"] = false}},
["lualine_y"] = {{"",
["draw_empty"] = true,
["separator"] = {["left"] = "",
["right"] = ""}},
{"t",
["maxcount"] = 999,
["separator"] = {["left"] = ""},
["timeout"] = 120},
{"branch",
["icon"] = "•",
["separator"] = {["left"] = ""}}},
["lualine_z"] = {{"",
["draw_empty"] = true,
["separator"] = {["left"] = "",
["right"] = ""}},
{"progress",
["separator"] = {["left"] = ""}},
{"location"},
{"fileformat",
["color"] = {["fg"] = "black"},
["symbols"] = {["dos"] = "",
["mac"] = "",
["unix"] = ""}}}}}


-- SECTION: treesitter-autocommands
vim.api.nvim_create_augroup("nvf_treesitter", { clear = true })

-- Enable treesitter highlighting for all filetypes
vim.api.nvim_create_autocmd("FileType", {
  group = "nvf_treesitter",
  pattern = "*",
  callback = function()
    pcall(vim.treesitter.start)
  end,
})


-- Enable treesitter highlighting for all filetypes
vim.api.nvim_create_autocmd("FileType", {
  group = "nvf_treesitter",
  pattern = "*",
  callback = function(args)

    vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
  end,
})





-- SECTION: treesitter-filetype-mappings
for lang, ft in pairs({}) do
  vim.treesitter.language.register(lang, ft)
end




-- SECTION: augroups
local nvf_autogroups = {}
for _, group in ipairs({{["clear"] = true,
["enable"] = true,
["name"] = "nvf_lazy_file_hooks"},
{["clear"] = true,
["enable"] = true,
["name"] = "nvf_lsp"}}) do
  if group.name then
    nvf_autogroups[group.name] = { clear = group.clear }
  end
end

for group_name, options in pairs(nvf_autogroups) do
  vim.api.nvim_create_augroup(group_name, options)
end


-- SECTION: autocmds
local nvf_autocommands = {{["command"] = "doautocmd User LazyFile",
["enable"] = true,
["event"] = {"BufReadPost",
"BufNewFile",
"BufWritePre"},
["group"] = "nvf_lazy_file_hooks",
["nested"] = false,
["once"] = true},
{["callback"] = function(event)
  local bufnr = event.buf
  local client = vim.lsp.get_client_by_id(event.data.client_id)
  default_on_attach(client, bufnr)

  
end
,
["desc"] = "LSP on-attach add keybinds, enable inlay hints, and other plugin integrations",
["enable"] = true,
["event"] = {"LspAttach"},
["group"] = "nvf_lsp",
["nested"] = false,
["once"] = false}}
for _, autocmd in ipairs(nvf_autocommands) do
  vim.api.nvim_create_autocmd(
    autocmd.event,
    {
      group     = autocmd.group,
      pattern   = autocmd.pattern,
      buffer    = autocmd.buffer,
      desc      = autocmd.desc,
      callback  = autocmd.callback,
      command   = autocmd.command,
      once      = autocmd.once,
      nested    = autocmd.nested
    }
  )
end


-- SECTION: basedpyright-util
local function basedpyright_set_python_path(server_name, command)
  local path = command.args
  local clients = vim.lsp.get_clients {
    bufnr = vim.api.nvim_get_current_buf(),
    name = server_name,
  }
  for _, client in ipairs(clients) do
    if client.settings then
      client.settings.python = vim.tbl_deep_extend('force', client.settings.python or {}, { pythonPath = path })
    else
      client.config.settings = vim.tbl_deep_extend('force', client.config.settings, { python = { pythonPath = path } })
    end
    client:notify('workspace/didChangeConfiguration', { settings = nil })
  end
end



-- SECTION: lsp-util
-- Port of nvim-lspconfig util
local util = { path = {} }

util.default_config = {
  log_level = vim.lsp.protocol.MessageType.Warning,
  message_level = vim.lsp.protocol.MessageType.Warning,
  settings = vim.empty_dict(),
  init_options = vim.empty_dict(),
  handlers = {},
  autostart = true,
  capabilities = vim.lsp.protocol.make_client_capabilities(),
}

-- global on_setup hook
util.on_setup = nil

do
  local validate = vim.validate
  local api = vim.api
  local lsp = vim.lsp
  local nvim_eleven = vim.fn.has 'nvim-0.11' == 1

  local iswin = vim.uv.os_uname().version:match 'Windows'

  local function escape_wildcards(path)
    return path:gsub('([%[%]%?%*])', '\\%1')
  end

  local function is_fs_root(path)
    if iswin then
      return path:match '^%a:$'
    else
      return path == '/'
    end
  end

  local function traverse_parents(path, cb)
    path = vim.uv.fs_realpath(path)
    local dir = path
    -- Just in case our algo is buggy, don't infinite loop.
    for _ = 1, 100 do
      dir = vim.fs.dirname(dir)
      if not dir then
        return
      end
      -- If we can't ascend further, then stop looking.
      if cb(dir, path) then
        return dir, path
      end
      if is_fs_root(dir) then
        break
      end
    end
  end

  util.root_pattern = function(...)
    local patterns = util.tbl_flatten { ... }
    return function(startpath)
      startpath = util.strip_archive_subpath(startpath)
      for _, pattern in ipairs(patterns) do
        local match = util.search_ancestors(startpath, function(path)
          for _, p in ipairs(vim.fn.glob(table.concat({ escape_wildcards(path), pattern }, '/'), true, true)) do
            if vim.uv.fs_stat(p) then
              return path
            end
          end
        end)

        if match ~= nil then
          return match
        end
      end
    end
  end

  util.root_markers_with_field = function(root_files, new_names, field, fname)
    local path = vim.fn.fnamemodify(fname, ':h')
    local found = vim.fs.find(new_names, { path = path, upward = true })

    for _, f in ipairs(found or {}) do
      -- Match the given `field`.
      for line in io.lines(f) do
        if line:find(field) then
          root_files[#root_files + 1] = vim.fs.basename(f)
          break
        end
      end
    end

    return root_files
  end

  util.insert_package_json = function(root_files, field, fname)
    return util.root_markers_with_field(root_files, { 'package.json', 'package.json5' }, field, fname)
  end

  util.strip_archive_subpath = function(path)
    -- Matches regex from zip.vim / tar.vim
    path = vim.fn.substitute(path, 'zipfile://\\(.\\{-}\\)::[^\\\\].*$', '\\1', '')
    path = vim.fn.substitute(path, 'tarfile:\\(.\\{-}\\)::.*$', '\\1', '')
    return path
  end

  util.get_typescript_server_path = function(root_dir)
    local project_roots = vim.fs.find('node_modules', { path = root_dir, upward = true, limit = math.huge })
    for _, project_root in ipairs(project_roots) do
      local typescript_path = project_root .. '/typescript'
      local stat = vim.loop.fs_stat(typescript_path)
      if stat and stat.type == 'directory' then
        return typescript_path .. '/lib'
      end
    end
    return ''
  end

  util.search_ancestors = function(startpath, func)
    if nvim_eleven then
      validate('func', func, 'function')
    end
    if func(startpath) then
      return startpath
    end
    local guard = 100
    for path in vim.fs.parents(startpath) do
      -- Prevent infinite recursion if our algorithm breaks
      guard = guard - 1
      if guard == 0 then
        return
      end

      if func(path) then
        return path
      end
    end
  end

  util.path.is_descendant = function(root, path)
    if not path then
      return false
    end

    local function cb(dir, _)
      return dir == root
    end

    local dir, _ = traverse_parents(path, cb)

    return dir == root
  end

  util.tbl_flatten = function(t)
    --- @diagnostic disable-next-line:deprecated
    return nvim_eleven and vim.iter(t):flatten(math.huge):totable() or vim.tbl_flatten(t)
  end
end


-- SECTION: rust-analyzer
local function rust_reload_workspace(bufnr)
  local clients = vim.lsp.get_clients { bufnr = bufnr, name = 'rust-analyzer' }
  for _, client in ipairs(clients) do
    vim.notify 'Reloading Cargo Workspace'
    ---@diagnostic disable-next-line:param-type-mismatch
    client:request('rust-analyzer/reloadWorkspace', nil, function(err)
      if err then
        error(tostring(err))
      end
      vim.notify 'Cargo workspace reloaded'
    end, 0)
  end
end

local function rust_user_sysroot_src()
  return vim.tbl_get(vim.lsp.config['rust-analyzer'], 'settings', 'rust-analyzer', 'cargo', 'sysrootSrc')
end

-- Determine location of sysroot for stdlib
local function rust_default_sysroot_src()
  local sysroot = vim.tbl_get(vim.lsp.config['rust-analyzer'], 'settings', 'rust-analyzer', 'cargo', 'sysroot')
  if not sysroot then
    local rustc = os.getenv 'RUSTC' or 'rustc'
    local result = vim.system({ rustc, '--print', 'sysroot' }, { text = true }):wait()

    local stdout = result.stdout
    if result.code == 0 and stdout then
      if string.sub(stdout, #stdout) == '\n' then
        if #stdout > 1 then
          sysroot = string.sub(stdout, 1, #stdout - 1)
        else
          sysroot = ''
        end
      else
        sysroot = stdout
      end
    end
  end

  return sysroot and vim.fs.joinpath(sysroot, 'lib/rustlib/src/rust/library') or nil
end

-- Determine if a given file belongs to an external library or our own code.
local function rust_is_library(fname)
  local user_home = vim.fs.normalize(vim.env.HOME)
  local cargo_home = os.getenv 'CARGO_HOME' or user_home .. '/.cargo'
  local registry = cargo_home .. '/registry/src'
  local git_registry = cargo_home .. '/git/checkouts'

  local rustup_home = os.getenv 'RUSTUP_HOME' or user_home .. '/.rustup'
  local toolchains = rustup_home .. '/toolchains'

  local sysroot_src = rust_user_sysroot_src() or rust_default_sysroot_src()

  for _, item in ipairs { toolchains, registry, git_registry, sysroot_src } do
    if item and vim.fs.relpath(item, fname) then
      local clients = vim.lsp.get_clients { name = 'rust-analyzer' }
      return #clients > 0 and clients[#clients].config.root_dir or nil
    end
  end
end


-- SECTION: lsp-servers
-- Individual LSP configurations managed by nvf.
vim.lsp.config["*"] = {["capabilities"] = capabilities,
["enable"] = true}

vim.lsp.config["basedpyright"] = {["cmd"] = {"/nix/store/r0cyr9cyqaydy0v9yj1q0la8qaiz04m4-basedpyright-1.40.2/bin/basedpyright-langserver",
"--stdio"},
["enable"] = true,
["filetypes"] = {"python"},
["on_attach"] = function(client, bufnr)
  vim.api.nvim_buf_create_user_command(bufnr, 'LspPyrightOrganizeImports', function()
    local params = {
      command = 'basedpyright.organizeimports',
      arguments = { vim.uri_from_bufnr(bufnr) },
    }

    -- Using client.request() directly because "basedpyright.organizeimports" is private
    -- (not advertised via capabilities), which client:exec_cmd() refuses to call.
    -- https://github.com/neovim/neovim/blob/c333d64663d3b6e0dd9aa440e433d346af4a3d81/runtime/lua/vim/lsp/client.lua#L1024-L1030
    client.request('workspace/executeCommand', params, nil, bufnr)
  end, {
    desc = 'Organize Imports',
  })

  vim.api.nvim_buf_create_user_command(bufnr, 'LspPyrightSetPythonPath', basedpyright_set_python_path, {
    desc = 'Reconfigure basedpyright with the provided python path',
    nargs = 1,
    complete = 'file',
  })
end
,
["root_markers"] = {"Pipfile",
"pyproject.toml",
"requirements.txt",
"setup.cfg",
"setup.py",
".git",
"pyrightconfig.json"},
["settings"] = {["basedpyright"] = {["analysis"] = {["autoSearchPaths"] = true,
["diagnosticMode"] = "openFilesOnly",
["useLibraryCodeForTypes"] = true}}}}

vim.lsp.config["nil"] = {["cmd"] = {"/nix/store/65cb3h6vdjlb87jfl5gv7c079j7qiywg-nil-2026-07-23/bin/nil"},
["enable"] = true,
["filetypes"] = {"nix"},
["root_markers"] = {"flake.nix",
".git"},
["settings"] = {["nil"] = {["nix"] = {["flake"] = {["autoArchive"] = true}}}}}

vim.lsp.config["ruff"] = {["cmd"] = {"/nix/store/fn7qgb196c5qkxcvblykdma94qczfvfw-ruff-0.17.4/bin/ruff",
"server"},
["enable"] = true,
["filetypes"] = {"python"},
["root_markers"] = {"Pipfile",
"pyproject.toml",
"requirements.txt",
"setup.cfg",
"setup.py",
".git"}}

vim.lsp.config["rust-analyzer"] = {["before_init"] = function(init_params, config)
  if config.settings and config.settings['rust-analyzer'] then
    init_params.initializationOptions = config.settings['rust-analyzer']
  end

  -- Allow for a single run of a program
  vim.lsp.commands['rust-analyzer.runSingle'] = function(command)
    local r = command.arguments[1]
    local cmd = { 'cargo', unpack(r.args.cargoArgs) }
    if r.args.executableArgs and #r.args.executableArgs > 0 then
      vim.list_extend(cmd, { '--', unpack(r.args.executableArgs) })
    end

    local proc = vim.system(cmd, { cwd = r.args.cwd, env = r.args.environment })

    local result = proc:wait()

    if result.code == 0 then
      vim.notify(result.stdout, vim.log.levels.INFO)
    else
      vim.notify(result.stderr, vim.log.levels.ERROR)
    end
  end
end
,
["capabilities"] = {["experimental"] = {["commands"] = {["commands"] = {"rust-analyzer.showReferences",
"rust-analyzer.runSingle",
"rust-analyzer.debugSingle"}},
["serverStatusNotification"] = true}},
["cmd"] = {"/nix/store/2fkjv7xrzd5d7kizmn6knnwfn0agf7sm-rust-analyzer-2026-11-16/bin/rust-analyzer"},
["enable"] = true,
["filetypes"] = {"rust"},
["on_attach"] = function(client, bufnr)
  vim.api.nvim_buf_create_user_command(bufnr, 'LspCargoReload', function()
    rust_reload_workspace(bufnr)
  end, { desc = 'Reload current cargo workspace' })
end
,
["root_dir"] = function(bufnr, on_dir)
  local fname = vim.api.nvim_buf_get_name(bufnr)
  local reused_dir = rust_is_library(fname)
  if reused_dir then
    on_dir(reused_dir)
    return
  end

  local cargo_crate_dir = vim.fs.root(fname, { 'Cargo.toml' })
  local cargo_workspace_root

  if cargo_crate_dir == nil then
    on_dir(
      vim.fs.root(fname, { 'rust-project.json' })
        or vim.fs.dirname(vim.fs.find('.git', { path = fname, upward = true })[1])
    )
    return
  end

  local cmd = {
    'cargo',
    'metadata',
    '--no-deps',
    '--format-version',
    '1',
    '--manifest-path',
    cargo_crate_dir .. '/Cargo.toml',
  }

  vim.system(cmd, { text = true }, function(output)
    if output.code == 0 then
      if output.stdout then
        local result = vim.json.decode(output.stdout)
        if result['workspace_root'] then
          cargo_workspace_root = vim.fs.normalize(result['workspace_root'])
        end
      end

      on_dir(cargo_workspace_root or cargo_crate_dir)
    else
      vim.schedule(function()
        vim.notify(('[rust_analyzer] cmd failed with code %d: %s\n%s'):format(output.code, cmd, output.stderr))
      end)
    end
  end)
end
}



-- Enable configured LSPs explicitly
vim.lsp.enable({"basedpyright",
"nil",
"ruff",
"rust-analyzer"})




