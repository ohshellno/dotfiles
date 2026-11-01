-- Box's Neovim, converted from the NixOS nvf configuration.
-- This is the Lua nvf generated, with Nix-store tool paths replaced by
-- command names. Plugins are installed by lazy.nvim (lua/plugins.lua);
-- the seven nvf lazy-loads still go through lz.n, which loads them via lazy.



-- SECTION: theme
require("catppuccin").setup({
  flavour = "mocha",
  color_overrides = { mocha = vim.json.decode([==[{"base":"#000000","black":"#000000","blue":"#89b4fa","crust":"#000000","flamingo":"#f2cdcd","gray":"#999999","green":"#a6e3a1","hover":"#1a1a1a","inactive":"#595959","lavender":"#b4befe","mantle":"#000000","maroon":"#eba0ac","mauve":"#cba6f7","outline":"#555555","overlay0":"#6c7086","overlay1":"#7f849c","overlay2":"#9399b2","peach":"#fab387","pink":"#f5c2e7","red":"#f38ba8","rosewater":"#f5e0dc","sapphire":"#74c7ec","sky":"#89dceb","subtext0":"#a6adc8","subtext1":"#bac2de","subtle":"#0d0d0d","surface0":"#313244","surface1":"#45475a","surface2":"#585b70","teal":"#94e2d5","text":"#cdd6f4","white":"#ffffff","yellow":"#f9e2af"}]==]) },
  custom_highlights = function()
    return vim.json.decode([==[{"@attribute":{"fg":"#f9e2af"},"@attribute.builtin":{"fg":"#f9e2af"},"@attribute.c_sharp":{"fg":"#f9e2af"},"@boolean":{"fg":"#fab387"},"@character":{"fg":"#94e2d5"},"@character.special":{"fg":"#f5c2e7"},"@character.special.html":{"fg":"#f5c2e7"},"@comment":{"fg":"#9399b2","italic":true},"@comment.documentation":{"fg":"#9399b2","italic":true},"@comment.error":{"fg":"#f38ba8"},"@comment.hint":{"fg":"#9399b2","italic":true},"@comment.note":{"fg":"#89dceb"},"@comment.todo":{"fg":"#94e2d5"},"@comment.warning":{"fg":"#f9e2af"},"@comment.warning.gitcommit":{"fg":"#f9e2af"},"@constant":{"fg":"#fab387"},"@constant.builtin":{"fg":"#f38ba8"},"@constant.java":{"fg":"#fab387"},"@constant.macro":{"fg":"#f5e0dc"},"@constructor":{"fg":"#74c7ec"},"@constructor.lua":{"fg":"#74c7ec"},"@constructor.python":{"fg":"#74c7ec"},"@diff.delta":{"fg":"#89b4fa"},"@diff.minus":{"fg":"#f38ba8"},"@diff.plus":{"fg":"#a6e3a1"},"@function":{"fg":"#89b4fa"},"@function.builtin":{"fg":"#89b4fa"},"@function.builtin.bash":{"fg":"#89b4fa"},"@function.call":{"fg":"#89b4fa"},"@function.macro":{"fg":"#f5e0dc"},"@function.method":{"fg":"#89b4fa"},"@function.method.call":{"fg":"#89b4fa"},"@function.method.call.php":{"fg":"#89b4fa"},"@function.method.php":{"fg":"#89b4fa"},"@keyword":{"fg":"#cba6f7"},"@keyword.conditional":{"fg":"#cba6f7","italic":true},"@keyword.conditional.ternary":{"fg":"#cba6f7","italic":true},"@keyword.coroutine":{"fg":"#cba6f7"},"@keyword.debug":{"fg":"#cba6f7"},"@keyword.directive":{"fg":"#cba6f7"},"@keyword.directive.css":{"fg":"#cba6f7"},"@keyword.directive.define":{"fg":"#cba6f7"},"@keyword.exception":{"fg":"#cba6f7"},"@keyword.export":{"fg":"#cba6f7"},"@keyword.function":{"fg":"#cba6f7"},"@keyword.import":{"fg":"#cba6f7"},"@keyword.import.c":{"fg":"#cba6f7"},"@keyword.import.cpp":{"fg":"#cba6f7"},"@keyword.modifier":{"fg":"#cba6f7"},"@keyword.operator":{"fg":"#cba6f7"},"@keyword.repeat":{"fg":"#cba6f7"},"@keyword.return":{"fg":"#cba6f7"},"@keyword.storage":{"fg":"#cba6f7"},"@keyword.type":{"fg":"#cba6f7"},"@label":{"fg":"#74c7ec"},"@label.yaml":{"fg":"#74c7ec"},"@lsp.type.attribute":{"fg":"#f9e2af"},"@lsp.type.class":{"fg":"#f9e2af"},"@lsp.type.comment":{"fg":"#9399b2","italic":true},"@lsp.type.decorator":{"fg":"#f9e2af"},"@lsp.type.enum":{"fg":"#f9e2af"},"@lsp.type.enumMember":{"fg":"#94e2d5"},"@lsp.type.field":{"fg":"#89b4fa"},"@lsp.type.function":{"fg":"#89b4fa"},"@lsp.type.interface":{"fg":"#f9e2af"},"@lsp.type.keyword":{"fg":"#cba6f7"},"@lsp.type.label":{"fg":"#74c7ec"},"@lsp.type.macro":{"fg":"#f5e0dc"},"@lsp.type.method":{"fg":"#89b4fa"},"@lsp.type.namespace":{"fg":"#f9e2af","italic":true},"@lsp.type.number":{"fg":"#fab387"},"@lsp.type.operator":{"fg":"#89dceb"},"@lsp.type.parameter":{"fg":"#eba0ac","italic":true},"@lsp.type.property":{"fg":"#89b4fa"},"@lsp.type.regexp":{"fg":"#f5c2e7"},"@lsp.type.string":{"fg":"#a6e3a1"},"@lsp.type.struct":{"fg":"#f9e2af"},"@lsp.type.type":{"fg":"#f9e2af"},"@lsp.type.typeParameter":{"fg":"#f9e2af"},"@lsp.type.variable":{"fg":"#ffffff"},"@lsp.typemod.class.defaultLibrary":{"fg":"#cba6f7"},"@lsp.typemod.function.builtin":{"fg":"#89b4fa"},"@lsp.typemod.function.defaultLibrary":{"fg":"#89b4fa"},"@lsp.typemod.type.defaultLibrary":{"fg":"#cba6f7"},"@lsp.typemod.variable.defaultLibrary":{"fg":"#f38ba8"},"@markup.heading":{"fg":"#f38ba8"},"@markup.heading.1":{"fg":"#f38ba8"},"@markup.heading.1.html":{"fg":"#f38ba8"},"@markup.heading.1.markdown":{"fg":"#f38ba8"},"@markup.heading.2":{"fg":"#fab387"},"@markup.heading.2.html":{"fg":"#fab387"},"@markup.heading.2.markdown":{"fg":"#fab387"},"@markup.heading.3":{"fg":"#f9e2af"},"@markup.heading.3.html":{"fg":"#f9e2af"},"@markup.heading.3.markdown":{"fg":"#f9e2af"},"@markup.heading.4":{"fg":"#a6e3a1"},"@markup.heading.4.html":{"fg":"#a6e3a1"},"@markup.heading.4.markdown":{"fg":"#a6e3a1"},"@markup.heading.5":{"fg":"#74c7ec"},"@markup.heading.5.html":{"fg":"#74c7ec"},"@markup.heading.5.markdown":{"fg":"#74c7ec"},"@markup.heading.6":{"fg":"#b4befe"},"@markup.heading.6.html":{"fg":"#b4befe"},"@markup.heading.6.markdown":{"fg":"#b4befe"},"@markup.heading.html":{"fg":"#89b4fa"},"@markup.heading.markdown":{"fg":"#f38ba8"},"@markup.italic":{"fg":"#f38ba8","italic":true},"@markup.link":{"fg":"#b4befe"},"@markup.link.label":{"fg":"#b4befe"},"@markup.link.label.html":{"fg":"#b4befe"},"@markup.link.uri":{"fg":"#b4befe"},"@markup.link.url":{"fg":"#89b4fa","italic":true,"underline":true},"@markup.list":{"fg":"#94e2d5"},"@markup.list.checked":{"fg":"#a6e3a1"},"@markup.list.unchecked":{"fg":"#9399b2"},"@markup.quote":{"fg":"#f5c2e7"},"@markup.raw":{"fg":"#a6e3a1"},"@markup.raw.block":{"fg":"#a6e3a1"},"@markup.strikethrough":{"strikethrough":true},"@markup.strong":{"bold":true,"fg":"#f38ba8"},"@module":{"fg":"#f9e2af","italic":true},"@module.builtin":{"fg":"#f9e2af","italic":true},"@number":{"fg":"#fab387"},"@number.css":{"fg":"#fab387"},"@number.float":{"fg":"#fab387"},"@operator":{"fg":"#89dceb"},"@property":{"fg":"#89b4fa"},"@property.class.css":{"fg":"#89b4fa"},"@property.css":{"fg":"#89b4fa"},"@property.id.css":{"fg":"#89b4fa"},"@property.scss":{"fg":"#89b4fa"},"@punctuation":{"fg":"#9399b2"},"@punctuation.bracket":{"fg":"#9399b2"},"@punctuation.delimiter":{"fg":"#9399b2"},"@punctuation.delimiter.regex":{"fg":"#9399b2"},"@punctuation.special":{"fg":"#89dceb"},"@string":{"fg":"#a6e3a1"},"@string.documentation":{"fg":"#a6e3a1"},"@string.escape":{"fg":"#f5c2e7"},"@string.plain.css":{"fg":"#a6e3a1"},"@string.regex":{"fg":"#a6e3a1"},"@string.regexp":{"fg":"#f5c2e7"},"@string.special":{"fg":"#89b4fa"},"@string.special.path":{"fg":"#89b4fa"},"@string.special.path.gitignore":{"fg":"#89b4fa"},"@string.special.symbol":{"fg":"#f38ba8"},"@string.special.symbol.ruby":{"fg":"#f38ba8"},"@string.special.url":{"fg":"#89b4fa","italic":true,"underline":true},"@string.special.url.html":{"fg":"#89b4fa","italic":true,"underline":true},"@tag":{"fg":"#89b4fa"},"@tag.attribute":{"fg":"#f9e2af"},"@tag.builtin":{"fg":"#89b4fa"},"@tag.delimiter":{"fg":"#9399b2"},"@type":{"fg":"#f9e2af"},"@type.builtin":{"fg":"#cba6f7"},"@type.css":{"fg":"#f9e2af"},"@type.definition":{"fg":"#f9e2af"},"@type.qualifier":{"fg":"#f9e2af"},"@type.tag.css":{"fg":"#89b4fa"},"@variable":{"fg":"#ffffff"},"@variable.builtin":{"fg":"#f38ba8"},"@variable.member":{"fg":"#89b4fa"},"@variable.member.yaml":{"fg":"#89b4fa"},"@variable.parameter":{"fg":"#eba0ac","italic":true},"@variable.parameter.bash":{"fg":"#eba0ac","italic":true},"@variable.parameter.builtin":{"fg":"#eba0ac","italic":true},"Added":{"fg":"#a6e3a1"},"Boolean":{"fg":"#fab387"},"Changed":{"fg":"#89b4fa"},"Character":{"fg":"#94e2d5"},"Comment":{"fg":"#9399b2","italic":true},"Conditional":{"fg":"#cba6f7","italic":true},"Constant":{"fg":"#fab387"},"Define":{"fg":"#cba6f7"},"Delimiter":{"fg":"#9399b2"},"Exception":{"fg":"#cba6f7"},"Float":{"fg":"#fab387"},"Function":{"fg":"#89b4fa"},"Identifier":{"fg":"#ffffff"},"Include":{"fg":"#cba6f7"},"Keyword":{"fg":"#cba6f7"},"Label":{"fg":"#74c7ec"},"Macro":{"fg":"#f5e0dc"},"Number":{"fg":"#fab387"},"Operator":{"fg":"#89dceb"},"PreProc":{"fg":"#f9e2af"},"Removed":{"fg":"#f38ba8"},"RenderMarkdownBullet":{"fg":"#94e2d5"},"RenderMarkdownChecked":{"fg":"#a6e3a1"},"RenderMarkdownH1":{"fg":"#f38ba8"},"RenderMarkdownH2":{"fg":"#fab387"},"RenderMarkdownH3":{"fg":"#f9e2af"},"RenderMarkdownH4":{"fg":"#a6e3a1"},"RenderMarkdownH5":{"fg":"#74c7ec"},"RenderMarkdownH6":{"fg":"#b4befe"},"RenderMarkdownLink":{"fg":"#b4befe"},"RenderMarkdownQuote":{"fg":"#f5c2e7"},"RenderMarkdownUnchecked":{"fg":"#9399b2"},"Repeat":{"fg":"#cba6f7"},"Special":{"fg":"#89dceb"},"SpecialChar":{"fg":"#f5c2e7"},"Statement":{"fg":"#cba6f7"},"StorageClass":{"fg":"#cba6f7"},"String":{"fg":"#a6e3a1"},"Structure":{"fg":"#cba6f7"},"Tag":{"fg":"#89b4fa"},"Type":{"fg":"#f9e2af"},"Typedef":{"fg":"#cba6f7"}}]==])
  end,
  integrations = {
    blink_cmp = true,
    lualine = true,
    gitsigns = true,
    treesitter = true,
    native_lsp = {
      enabled = true,
      underlines = {
        errors = { "undercurl" },
        hints = { "undercurl" },
        warnings = { "undercurl" },
        information = { "undercurl" },
      },
    },
    which_key = true,
    dap = { enabled = true, enable_ui = true },
    fidget = true,
    mini = { enabled = true },
    snacks = true,
  },
})
vim.cmd.colorscheme("catppuccin")

local ui = vim.json.decode([==[{"bg":"#000000","border":"#555555","border_bright":"#ffffff","bright":"#ffffff","error":"#f38ba8","fg":"#ffffff","hint":"#94e2d5","information":"#89dceb","muted":"#999999","panel":"#000000","panel_alt":"#0d0d0d","search":"#f9e2af","selection":"#1a1a1a","subtle":"#6c7086","text":"#a6adc8","warning":"#f9e2af"}]==])

local set_hl = vim.api.nvim_set_hl
local groups = {
  Normal = { fg = ui.fg, bg = ui.bg },
  NormalNC = { fg = ui.fg, bg = ui.bg },
  NormalFloat = { fg = ui.fg, bg = ui.panel },
  FloatBorder = { fg = ui.border_bright, bg = ui.panel },
  FloatTitle = { fg = ui.bright, bg = ui.panel },
  CmdLine = { fg = ui.bright, bg = ui.panel_alt },
  MsgArea = { fg = ui.bright, bg = ui.bg },
  SignColumn = { bg = ui.bg },
  LineNr = { fg = ui.subtle, bg = ui.bg },
  CursorLineNr = { fg = ui.bright, bg = ui.bg, bold = true },
  CursorLine = { bg = ui.panel },
  CursorColumn = { bg = ui.panel },
  EndOfBuffer = { fg = ui.bg, bg = ui.bg },
  VertSplit = { fg = ui.border, bg = ui.bg },
  WinSeparator = { fg = ui.border, bg = ui.bg },
  StatusLine = { fg = ui.fg, bg = ui.panel_alt },
  StatusLineNC = { fg = ui.muted, bg = ui.panel },
  TabLine = { fg = ui.muted, bg = ui.panel },
  TabLineFill = { bg = ui.bg },
  TabLineSel = { fg = ui.bright, bg = ui.panel_alt, bold = true },
  Pmenu = { fg = ui.text, bg = ui.panel },
  PmenuSel = { fg = ui.bright, bg = ui.panel_alt, bold = true },
  PmenuSbar = { bg = ui.panel_alt },
  PmenuThumb = { bg = ui.border },
  Folded = { fg = ui.muted, bg = ui.panel },
  FoldColumn = { fg = ui.subtle, bg = ui.bg },
  Visual = { bg = ui.selection },
  VisualNOS = { bg = ui.selection },
  Search = { fg = ui.bg, bg = ui.search },
  IncSearch = { fg = ui.bg, bg = ui.bright },
  DiagnosticError = { fg = ui.error },
  DiagnosticWarn = { fg = ui.warning },
  DiagnosticInfo = { fg = ui.information },
  DiagnosticHint = { fg = ui.hint },
  DiagnosticVirtualTextError = { fg = ui.error, bg = ui.panel },
  DiagnosticVirtualTextWarn = { fg = ui.warning, bg = ui.panel },
  DiagnosticVirtualTextInfo = { fg = ui.information, bg = ui.panel },
  DiagnosticVirtualTextHint = { fg = ui.hint, bg = ui.panel },
  DiagnosticUnderlineError = { sp = ui.error, undercurl = true },
  DiagnosticUnderlineWarn = { sp = ui.warning, undercurl = true },
  DiagnosticUnderlineInfo = { sp = ui.information, undercurl = true },
  DiagnosticUnderlineHint = { sp = ui.hint, undercurl = true },
  WhichKey = { fg = ui.bright },
  WhichKeyGroup = { fg = ui.text },
  WhichKeyDesc = { fg = ui.fg },
  WhichKeySeparator = { fg = ui.subtle },
  WhichKeyFloat = { bg = ui.panel },
  SnacksNormal = { fg = ui.fg, bg = ui.panel },
  SnacksPicker = { fg = ui.fg, bg = ui.panel },
  SnacksPickerBorder = { fg = ui.border_bright, bg = ui.panel },
  SnacksPickerInput = { fg = ui.bright, bg = ui.panel_alt },
  SnacksPickerInputBorder = { fg = ui.border_bright, bg = ui.panel_alt },
  SnacksPickerTitle = { fg = ui.bright, bg = ui.panel },
  SnacksNotifierBorderDebug = { fg = ui.border_bright, bg = ui.panel },
  SnacksNotifierBorderError = { fg = ui.border_bright, bg = ui.panel },
  SnacksNotifierBorderInfo = { fg = ui.border_bright, bg = ui.panel },
  SnacksNotifierBorderTrace = { fg = ui.border_bright, bg = ui.panel },
  SnacksNotifierBorderWarn = { fg = ui.border_bright, bg = ui.panel },
  NoiceCmdline = { fg = ui.bright, bg = ui.panel_alt },
  NoiceCmdlinePopup = { fg = ui.bright, bg = ui.panel_alt },
  NoiceCmdlinePopupBorder = { fg = ui.border_bright, bg = ui.panel_alt },
  NoiceCmdlineIcon = { fg = ui.bright, bg = ui.panel_alt },
  NoicePopupmenu = { fg = ui.bright, bg = ui.panel },
  NoicePopupmenuBorder = { fg = ui.border_bright, bg = ui.panel },
  TroubleNormal = { fg = ui.fg, bg = ui.panel },
  TroubleNormalNC = { fg = ui.fg, bg = ui.panel },
  TroublePreview = { fg = ui.fg, bg = ui.panel },
  OilDir = { fg = ui.bright, bg = ui.bg, bold = true },
  OilDirHidden = { fg = ui.text, bg = ui.bg },
  OilDirIcon = { fg = ui.bright, bg = ui.bg },
  AlphaHeader = { fg = ui.bright, bg = ui.bg, bold = true },
  AlphaButtons = { fg = ui.text, bg = ui.bg },
  AlphaShortcut = { fg = ui.bright, bg = ui.bg, bold = true },
  AlphaFooter = { fg = ui.muted, bg = ui.bg },
  RenderMarkdownCode = { bg = ui.bg },
  RenderMarkdownCodeInline = { fg = "#a6e3a1", bg = ui.bg },
}
for level = 1, 6 do
  groups["RenderMarkdownH" .. level .. "Bg"] = { bg = ui.bg }
end

-- Apply after Catppuccin's deep merge so an upstream style/link cannot
-- survive on a role that is plain in the Helix reference.
local syntax = vim.json.decode([==[{"@attribute":{"fg":"#f9e2af"},"@attribute.builtin":{"fg":"#f9e2af"},"@attribute.c_sharp":{"fg":"#f9e2af"},"@boolean":{"fg":"#fab387"},"@character":{"fg":"#94e2d5"},"@character.special":{"fg":"#f5c2e7"},"@character.special.html":{"fg":"#f5c2e7"},"@comment":{"fg":"#9399b2","italic":true},"@comment.documentation":{"fg":"#9399b2","italic":true},"@comment.error":{"fg":"#f38ba8"},"@comment.hint":{"fg":"#9399b2","italic":true},"@comment.note":{"fg":"#89dceb"},"@comment.todo":{"fg":"#94e2d5"},"@comment.warning":{"fg":"#f9e2af"},"@comment.warning.gitcommit":{"fg":"#f9e2af"},"@constant":{"fg":"#fab387"},"@constant.builtin":{"fg":"#f38ba8"},"@constant.java":{"fg":"#fab387"},"@constant.macro":{"fg":"#f5e0dc"},"@constructor":{"fg":"#74c7ec"},"@constructor.lua":{"fg":"#74c7ec"},"@constructor.python":{"fg":"#74c7ec"},"@diff.delta":{"fg":"#89b4fa"},"@diff.minus":{"fg":"#f38ba8"},"@diff.plus":{"fg":"#a6e3a1"},"@function":{"fg":"#89b4fa"},"@function.builtin":{"fg":"#89b4fa"},"@function.builtin.bash":{"fg":"#89b4fa"},"@function.call":{"fg":"#89b4fa"},"@function.macro":{"fg":"#f5e0dc"},"@function.method":{"fg":"#89b4fa"},"@function.method.call":{"fg":"#89b4fa"},"@function.method.call.php":{"fg":"#89b4fa"},"@function.method.php":{"fg":"#89b4fa"},"@keyword":{"fg":"#cba6f7"},"@keyword.conditional":{"fg":"#cba6f7","italic":true},"@keyword.conditional.ternary":{"fg":"#cba6f7","italic":true},"@keyword.coroutine":{"fg":"#cba6f7"},"@keyword.debug":{"fg":"#cba6f7"},"@keyword.directive":{"fg":"#cba6f7"},"@keyword.directive.css":{"fg":"#cba6f7"},"@keyword.directive.define":{"fg":"#cba6f7"},"@keyword.exception":{"fg":"#cba6f7"},"@keyword.export":{"fg":"#cba6f7"},"@keyword.function":{"fg":"#cba6f7"},"@keyword.import":{"fg":"#cba6f7"},"@keyword.import.c":{"fg":"#cba6f7"},"@keyword.import.cpp":{"fg":"#cba6f7"},"@keyword.modifier":{"fg":"#cba6f7"},"@keyword.operator":{"fg":"#cba6f7"},"@keyword.repeat":{"fg":"#cba6f7"},"@keyword.return":{"fg":"#cba6f7"},"@keyword.storage":{"fg":"#cba6f7"},"@keyword.type":{"fg":"#cba6f7"},"@label":{"fg":"#74c7ec"},"@label.yaml":{"fg":"#74c7ec"},"@lsp.type.attribute":{"fg":"#f9e2af"},"@lsp.type.class":{"fg":"#f9e2af"},"@lsp.type.comment":{"fg":"#9399b2","italic":true},"@lsp.type.decorator":{"fg":"#f9e2af"},"@lsp.type.enum":{"fg":"#f9e2af"},"@lsp.type.enumMember":{"fg":"#94e2d5"},"@lsp.type.field":{"fg":"#89b4fa"},"@lsp.type.function":{"fg":"#89b4fa"},"@lsp.type.interface":{"fg":"#f9e2af"},"@lsp.type.keyword":{"fg":"#cba6f7"},"@lsp.type.label":{"fg":"#74c7ec"},"@lsp.type.macro":{"fg":"#f5e0dc"},"@lsp.type.method":{"fg":"#89b4fa"},"@lsp.type.namespace":{"fg":"#f9e2af","italic":true},"@lsp.type.number":{"fg":"#fab387"},"@lsp.type.operator":{"fg":"#89dceb"},"@lsp.type.parameter":{"fg":"#eba0ac","italic":true},"@lsp.type.property":{"fg":"#89b4fa"},"@lsp.type.regexp":{"fg":"#f5c2e7"},"@lsp.type.string":{"fg":"#a6e3a1"},"@lsp.type.struct":{"fg":"#f9e2af"},"@lsp.type.type":{"fg":"#f9e2af"},"@lsp.type.typeParameter":{"fg":"#f9e2af"},"@lsp.type.variable":{"fg":"#ffffff"},"@lsp.typemod.class.defaultLibrary":{"fg":"#cba6f7"},"@lsp.typemod.function.builtin":{"fg":"#89b4fa"},"@lsp.typemod.function.defaultLibrary":{"fg":"#89b4fa"},"@lsp.typemod.type.defaultLibrary":{"fg":"#cba6f7"},"@lsp.typemod.variable.defaultLibrary":{"fg":"#f38ba8"},"@markup.heading":{"fg":"#f38ba8"},"@markup.heading.1":{"fg":"#f38ba8"},"@markup.heading.1.html":{"fg":"#f38ba8"},"@markup.heading.1.markdown":{"fg":"#f38ba8"},"@markup.heading.2":{"fg":"#fab387"},"@markup.heading.2.html":{"fg":"#fab387"},"@markup.heading.2.markdown":{"fg":"#fab387"},"@markup.heading.3":{"fg":"#f9e2af"},"@markup.heading.3.html":{"fg":"#f9e2af"},"@markup.heading.3.markdown":{"fg":"#f9e2af"},"@markup.heading.4":{"fg":"#a6e3a1"},"@markup.heading.4.html":{"fg":"#a6e3a1"},"@markup.heading.4.markdown":{"fg":"#a6e3a1"},"@markup.heading.5":{"fg":"#74c7ec"},"@markup.heading.5.html":{"fg":"#74c7ec"},"@markup.heading.5.markdown":{"fg":"#74c7ec"},"@markup.heading.6":{"fg":"#b4befe"},"@markup.heading.6.html":{"fg":"#b4befe"},"@markup.heading.6.markdown":{"fg":"#b4befe"},"@markup.heading.html":{"fg":"#89b4fa"},"@markup.heading.markdown":{"fg":"#f38ba8"},"@markup.italic":{"fg":"#f38ba8","italic":true},"@markup.link":{"fg":"#b4befe"},"@markup.link.label":{"fg":"#b4befe"},"@markup.link.label.html":{"fg":"#b4befe"},"@markup.link.uri":{"fg":"#b4befe"},"@markup.link.url":{"fg":"#89b4fa","italic":true,"underline":true},"@markup.list":{"fg":"#94e2d5"},"@markup.list.checked":{"fg":"#a6e3a1"},"@markup.list.unchecked":{"fg":"#9399b2"},"@markup.quote":{"fg":"#f5c2e7"},"@markup.raw":{"fg":"#a6e3a1"},"@markup.raw.block":{"fg":"#a6e3a1"},"@markup.strikethrough":{"strikethrough":true},"@markup.strong":{"bold":true,"fg":"#f38ba8"},"@module":{"fg":"#f9e2af","italic":true},"@module.builtin":{"fg":"#f9e2af","italic":true},"@number":{"fg":"#fab387"},"@number.css":{"fg":"#fab387"},"@number.float":{"fg":"#fab387"},"@operator":{"fg":"#89dceb"},"@property":{"fg":"#89b4fa"},"@property.class.css":{"fg":"#89b4fa"},"@property.css":{"fg":"#89b4fa"},"@property.id.css":{"fg":"#89b4fa"},"@property.scss":{"fg":"#89b4fa"},"@punctuation":{"fg":"#9399b2"},"@punctuation.bracket":{"fg":"#9399b2"},"@punctuation.delimiter":{"fg":"#9399b2"},"@punctuation.delimiter.regex":{"fg":"#9399b2"},"@punctuation.special":{"fg":"#89dceb"},"@string":{"fg":"#a6e3a1"},"@string.documentation":{"fg":"#a6e3a1"},"@string.escape":{"fg":"#f5c2e7"},"@string.plain.css":{"fg":"#a6e3a1"},"@string.regex":{"fg":"#a6e3a1"},"@string.regexp":{"fg":"#f5c2e7"},"@string.special":{"fg":"#89b4fa"},"@string.special.path":{"fg":"#89b4fa"},"@string.special.path.gitignore":{"fg":"#89b4fa"},"@string.special.symbol":{"fg":"#f38ba8"},"@string.special.symbol.ruby":{"fg":"#f38ba8"},"@string.special.url":{"fg":"#89b4fa","italic":true,"underline":true},"@string.special.url.html":{"fg":"#89b4fa","italic":true,"underline":true},"@tag":{"fg":"#89b4fa"},"@tag.attribute":{"fg":"#f9e2af"},"@tag.builtin":{"fg":"#89b4fa"},"@tag.delimiter":{"fg":"#9399b2"},"@type":{"fg":"#f9e2af"},"@type.builtin":{"fg":"#cba6f7"},"@type.css":{"fg":"#f9e2af"},"@type.definition":{"fg":"#f9e2af"},"@type.qualifier":{"fg":"#f9e2af"},"@type.tag.css":{"fg":"#89b4fa"},"@variable":{"fg":"#ffffff"},"@variable.builtin":{"fg":"#f38ba8"},"@variable.member":{"fg":"#89b4fa"},"@variable.member.yaml":{"fg":"#89b4fa"},"@variable.parameter":{"fg":"#eba0ac","italic":true},"@variable.parameter.bash":{"fg":"#eba0ac","italic":true},"@variable.parameter.builtin":{"fg":"#eba0ac","italic":true},"Added":{"fg":"#a6e3a1"},"Boolean":{"fg":"#fab387"},"Changed":{"fg":"#89b4fa"},"Character":{"fg":"#94e2d5"},"Comment":{"fg":"#9399b2","italic":true},"Conditional":{"fg":"#cba6f7","italic":true},"Constant":{"fg":"#fab387"},"Define":{"fg":"#cba6f7"},"Delimiter":{"fg":"#9399b2"},"Exception":{"fg":"#cba6f7"},"Float":{"fg":"#fab387"},"Function":{"fg":"#89b4fa"},"Identifier":{"fg":"#ffffff"},"Include":{"fg":"#cba6f7"},"Keyword":{"fg":"#cba6f7"},"Label":{"fg":"#74c7ec"},"Macro":{"fg":"#f5e0dc"},"Number":{"fg":"#fab387"},"Operator":{"fg":"#89dceb"},"PreProc":{"fg":"#f9e2af"},"Removed":{"fg":"#f38ba8"},"RenderMarkdownBullet":{"fg":"#94e2d5"},"RenderMarkdownChecked":{"fg":"#a6e3a1"},"RenderMarkdownH1":{"fg":"#f38ba8"},"RenderMarkdownH2":{"fg":"#fab387"},"RenderMarkdownH3":{"fg":"#f9e2af"},"RenderMarkdownH4":{"fg":"#a6e3a1"},"RenderMarkdownH5":{"fg":"#74c7ec"},"RenderMarkdownH6":{"fg":"#b4befe"},"RenderMarkdownLink":{"fg":"#b4befe"},"RenderMarkdownQuote":{"fg":"#f5c2e7"},"RenderMarkdownUnchecked":{"fg":"#9399b2"},"Repeat":{"fg":"#cba6f7"},"Special":{"fg":"#89dceb"},"SpecialChar":{"fg":"#f5c2e7"},"Statement":{"fg":"#cba6f7"},"StorageClass":{"fg":"#cba6f7"},"String":{"fg":"#a6e3a1"},"Structure":{"fg":"#cba6f7"},"Tag":{"fg":"#89b4fa"},"Type":{"fg":"#f9e2af"},"Typedef":{"fg":"#cba6f7"}}]==])
local ansi = vim.json.decode([==[["#45475a","#f38ba8","#a6e3a1","#f9e2af","#89b4fa","#f5c2e7","#94e2d5","#bac2de","#585b70","#f38ba8","#a6e3a1","#f9e2af","#89b4fa","#f5c2e7","#94e2d5","#a6adc8"]]==])
local function apply_sombra()
  for index, color in ipairs(ansi) do
    vim.g["terminal_color_" .. (index - 1)] = color
  end
  for group, opts in pairs(syntax) do
    set_hl(0, group, opts)
  end
  for group, opts in pairs(groups) do
    set_hl(0, group, opts)
  end
end
apply_sombra()
vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("SombraTheme", { clear = true }),
  pattern = "catppuccin*",
  callback = apply_sombra,
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = "minifiles",
  callback = function(args)
    local win = vim.fn.bufwinid(args.buf)
    if win ~= -1 then
      vim.api.nvim_set_hl(0, "FloatBorder", { fg = ui.border_bright, bg = ui.panel })
      vim.wo[win].winhighlight = "FloatBorder:FloatBorder,NormalFloat:NormalFloat"
    end
  end,
})



-- SECTION: filetype
vim.filetype.add({})


-- SECTION: globalsScript
vim.g.editorconfig = true
vim.g.mapleader = " "
vim.g.maplocalleader = ","


-- SECTION: basic
vim.cmd("syntax on")








vim.o.smartcase = false
vim.o.ignorecase = false



-- SECTION: optionsScript
vim.opt.autoindent = true
vim.opt.backup = false
vim.opt.clipboard = "unnamedplus"
vim.opt.cmdheight = 1
vim.opt.cursorline = true
vim.opt.cursorlineopt = "line"
vim.opt.encoding = "utf-8"
vim.opt.errorbells = false
vim.opt.expandtab = true
vim.opt.hidden = true
vim.opt.mouse = "a"
vim.opt.mousemoveevent = true
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.shiftwidth = 2
vim.opt.signcolumn = "yes"
vim.opt.softtabstop = 2
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.swapfile = false
vim.opt.tabstop = 2
vim.opt.termguicolors = true
vim.opt.timeoutlen = 400
vim.opt.tm = 500
vim.opt.updatetime = 250
vim.opt.visualbell = false
vim.opt.wrap = false
vim.opt.writebackup = false


-- SECTION: lazyConfigs
require('lz.n').load({{"blink-cmp",
["after"] = function()
  
  require("blink.cmp").setup({["appearance"] = {["nerd_font_variant"] = "mono",
["use_nvim_cmp_as_default"] = false},
["cmdline"] = {["keymap"] = {["<C-Space>"] = {"show",
"fallback"},
["<C-d>"] = {"scroll_documentation_up",
"fallback"},
["<C-e>"] = {"hide",
"fallback"},
["<C-f>"] = {"scroll_documentation_down",
"fallback"},
["<S-Tab>"] = {"select_prev",
"fallback"},
["<Tab>"] = {"select_next",
"show",
"fallback"},
["preset"] = "none"}},
["completion"] = {["documentation"] = {["auto_show"] = true,
["auto_show_delay_ms"] = 80,
["update_delay_ms"] = 50,
["window"] = {["border"] = "rounded",
["max_height"] = 18,
["max_width"] = 64,
["min_width"] = 24,
["scrollbar"] = true}},
["ghost_text"] = {["enabled"] = false},
["list"] = {["selection"] = {["auto_insert"] = false,
["preselect"] = true}},
["menu"] = {["auto_show"] = true,
["auto_show_delay_ms"] = 0,
["border"] = "rounded",
["direction_priority"] = {"s",
"n"},
["draw"] = {["columns"] = {{"kind_icon"},
{"label",
"label_description"},
{"kind"}},
["gap"] = 1,
["padding"] = 1},
["enabled"] = true,
["max_height"] = 10,
["min_width"] = 28,
["scrollbar"] = true},
["trigger"] = {["show_on_insert"] = false,
["show_on_keyword"] = true,
["show_on_trigger_character"] = true}},
["fuzzy"] = {["implementation"] = "prefer_rust",
["prebuilt_binaries"] = {["download"] = true}},
["keymap"] = {["<C-Space>"] = {"show",
"fallback",
"show",
"show_documentation",
"hide_documentation"},
["<C-b>"] = {"scroll_documentation_up"},
["<C-d>"] = {"scroll_documentation_up",
"fallback"},
["<C-e>"] = {"hide",
"fallback",
"hide",
"cancel"},
["<C-f>"] = {"scroll_documentation_down",
"fallback",
"scroll_documentation_down"},
["<C-n>"] = {"select_next"},
["<C-p>"] = {"select_prev"},
["<C-y>"] = {"select_and_accept"},
["<CR>"] = {"accept",
"fallback",
"accept",
"fallback"},
["<S-Tab>"] = {"select_prev",
"snippet_backward",
"fallback",
"select_prev",
"fallback"},
["<Tab>"] = {"select_next",
"snippet_forward",
function(cmp)
  local line, col = unpack(vim.api.nvim_win_get_cursor(0))
  has_words_before = col ~= 0 and vim.api.nvim_buf_get_lines(0, line - 1, line, true)[1]:sub(col, col):match("%s") == nil

  if has_words_before then
    return cmp.show()
  end
end
,
"fallback",
"select_next",
"fallback"},
["preset"] = "none"},
["signature"] = {["enabled"] = true,
["trigger"] = {["show_on_accept"] = true,
["show_on_accept_on_trigger_character"] = true,
["show_on_insert"] = false,
["show_on_insert_on_trigger_character"] = true,
["show_on_keyword"] = false,
["show_on_trigger_character"] = true},
["window"] = {["border"] = "rounded",
["max_height"] = 14,
["max_width"] = 64,
["min_width"] = 24}},
["snippets"] = {["preset"] = "luasnip"},
["sources"] = {["default"] = {"lazydev",
"lsp",
"path",
"snippets",
"buffer",
"lsp",
"path",
"snippets",
"buffer"},
["per_filetype"] = {["mojo"] = {"lsp",
"mojo",
"snippets",
"buffer",
"path"}},
["providers"] = {["lazydev"] = {["module"] = "lazydev.integrations.blink",
["name"] = "LazyDev",
["score_offset"] = 100},
["mojo"] = {["module"] = "mojo.adapters.blink",
["name"] = "Mojo"}}}})
  
end
},
{"fidget-nvim",
["after"] = function()
  
  require("fidget").setup({["logger"] = {["float_precision"] = 0.010000,
["level"] = vim.log.levels.WARN,
["max_size"] = 10000,
["path"] = string.format("%s/fidget.nvim.log", vim.fn.stdpath("cache"))
},
["notification"] = {["configs"] = {["default"] = require('fidget.notification').default_config},
["filter"] = vim.log.levels.INFO,
["history_size"] = 128,
["override_vim_notify"] = false,
["poll_rate"] = 10,
["redirect"] = function(msg, level, opts)
  if opts and opts.on_open then
    return require("fidget.integration.nvim-notify").delegate(msg, level, opts)
  end
end
,
["view"] = {["align"] = "message",
["group_separator"] = "---",
["group_separator_hl"] = "Comment",
["icon_separator"] = " ",
["line_margin"] = 1,
["reflow"] = "false",
["render_message"] = function(msg, cnt)
  return cnt == 1 and msg or string.format("(%dx) %s", cnt, msg)
end
,
["stack_upwards"] = true},
["window"] = {["align"] = "bottom",
["avoid"] = {},
["border"] = "rounded",
["border_hl"] = "",
["max_height"] = 0,
["max_width"] = 0,
["normal_hl"] = "Comment",
["relative"] = "editor",
["tabstop"] = 8,
["winblend"] = 100,
["x_padding"] = 1,
["y_padding"] = 0,
["zindex"] = 45}},
["progress"] = {["clear_on_detach"] = function(client_id)
  local client = vim.lsp.get_client_by_id(client_id)
  return client and client.name or nil
end
,
["display"] = {["done_icon"] = "✓",
["done_style"] = "Constant",
["done_ttl"] = 3,
["format_annote"] = function(msg) return msg.title end
,
["format_group_name"] = function(group) return tostring(group) end
,
["format_message"] = require("fidget.progress.display").default_format_message
,
["group_style"] = "Title",
["icon_style"] = "Question",
["overrides"] = {},
["priority"] = 30,
["progress_icon"] = {["pattern"] = "dots",
["period"] = 1},
["progress_style"] = "WarningMsg",
["progress_ttl"] = 99999,
["render_limit"] = 16,
["skip_history"] = true},
["ignore"] = {"mojo"},
["ignore_done_already"] = false,
["ignore_empty_message"] = false,
["lsp"] = {["log_handler"] = false,
["progress_ringbuf_size"] = 100},
["notification_group"] = function(msg)
  return msg.lsp_client.name
end
,
["poll_rate"] = 0,
["suppress_on_insert"] = false}})
  
end
,
["event"] = "LspAttach"},
{"gitlinker-nvim",
["after"] = function()
  
  require("gitlinker").setup({})
  
end
,
["cmd"] = {"GitLink"}},
{"hunk-nvim",
["after"] = function()
  
  require("hunk").setup({})
  
end
},
{"nvim-dap-ui",
["after"] = function()
  
  require("dapui").setup({})
  
end
,
["keys"] = {{"<leader>du",
function() require('dapui').toggle() end,
["desc"] = "Toggle DAP-UI",
["expr"] = false,
["mode"] = "n",
["noremap"] = true,
["nowait"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false}}},
{"nvim-web-devicons",
["after"] = function()
  
  require("nvim-web-devicons").setup({["color_icons"] = true,
["override"] = {}})
  
end
,
["event"] = {"DeferredUIEnter"}},
{"smart-splits",
["after"] = function()
  
  require("smart-splits").setup({})
  
end
,
["event"] = {"DeferredUIEnter"},
["keys"] = {{"<A-h>",
function() require('smart-splits').resize_left() end,
["desc"] = "Resize Window/Pane Left",
["expr"] = false,
["mode"] = "n",
["noremap"] = true,
["nowait"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false},
{"<A-j>",
function() require('smart-splits').resize_down() end,
["desc"] = "Resize Window/Pane Down",
["expr"] = false,
["mode"] = "n",
["noremap"] = true,
["nowait"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false},
{"<A-k>",
function() require('smart-splits').resize_up() end,
["desc"] = "Resize Window/Pane Up",
["expr"] = false,
["mode"] = "n",
["noremap"] = true,
["nowait"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false},
{"<A-l>",
function() require('smart-splits').resize_right() end,
["desc"] = "Resize Window/Pane Right",
["expr"] = false,
["mode"] = "n",
["noremap"] = true,
["nowait"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false},
{"<C-h>",
function() require('smart-splits').move_cursor_left() end,
["desc"] = "Focus Window/Pane on the Left",
["expr"] = false,
["mode"] = "n",
["noremap"] = true,
["nowait"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false},
{"<C-j>",
function() require('smart-splits').move_cursor_down() end,
["desc"] = "Focus Window/Pane Below",
["expr"] = false,
["mode"] = "n",
["noremap"] = true,
["nowait"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false},
{"<C-k>",
function() require('smart-splits').move_cursor_up() end,
["desc"] = "Focus Window/Pane Above",
["expr"] = false,
["mode"] = "n",
["noremap"] = true,
["nowait"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false},
{"<C-l>",
function() require('smart-splits').move_cursor_right() end,
["desc"] = "Focus Window/Pane on the Right",
["expr"] = false,
["mode"] = "n",
["noremap"] = true,
["nowait"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false},
{"<C-\\>",
function() require('smart-splits').move_cursor_previous() end,
["desc"] = "Focus Previous Window/Pane",
["expr"] = false,
["mode"] = "n",
["noremap"] = true,
["nowait"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false},
{"<leader><leader>h",
function() require('smart-splits').swap_buf_left() end,
["desc"] = "Swap Buffer Left",
["expr"] = false,
["mode"] = "n",
["noremap"] = true,
["nowait"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false},
{"<leader><leader>j",
function() require('smart-splits').swap_buf_down() end,
["desc"] = "Swap Buffer Down",
["expr"] = false,
["mode"] = "n",
["noremap"] = true,
["nowait"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false},
{"<leader><leader>k",
function() require('smart-splits').swap_buf_up() end,
["desc"] = "Swap Buffer Up",
["expr"] = false,
["mode"] = "n",
["noremap"] = true,
["nowait"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false},
{"<leader><leader>l",
function() require('smart-splits').swap_buf_right() end,
["desc"] = "Swap Buffer Right",
["expr"] = false,
["mode"] = "n",
["noremap"] = true,
["nowait"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false}}}})


-- SECTION: pluginConfigs
-- SECTION: alpha
require('alpha').setup(require'alpha.themes.dashboard'.config)


-- SECTION: conform-nvim
require("conform").setup({["default_format_opts"] = {["lsp_format"] = "fallback"},
["format_after_save"] = function()
  if not vim.g.formatsave or vim.b.disableFormatSave then
    return
  else
    return {["lsp_format"] = "fallback"}
  end
end
,
["format_on_save"] = function()
  if not vim.g.formatsave or vim.b.disableFormatSave then
    return
  else
    return {lsp_format = "fallback", timeout_ms = 500}
  end
end
,
["formatters"] = {["alejandra"] = {["command"] = "alejandra"},
["clang-format"] = {["command"] = "clang-format"},
["gofumpt"] = {["command"] = "gofumpt"},
["prettier"] = {["command"] = "prettier"},
["ruff"] = {["args"] = {"format",
"-"},
["command"] = "ruff"},
["rustfmt"] = {["command"] = "rustfmt"}},
["formatters_by_ft"] = {["c"] = {"clang-format"},
["cpp"] = {"clang-format"},
["go"] = {"gofumpt"},
["javascript"] = {"prettier"},
["javascriptreact"] = {"prettier"},
["nix"] = {"alejandra"},
["python"] = {"ruff"},
["rust"] = {"rustfmt"},
["typescript"] = {"prettier"},
["typescriptreact"] = {"prettier"}}})


-- SECTION: git-conflict
require('git-conflict').setup({["default_mappings"] = false})


-- SECTION: gitsigns
require('gitsigns').setup({["current_line_blame"] = true,
["current_line_blame_opts"] = {["delay"] = 300,
["virt_text"] = true,
["virt_text_pos"] = "eol"},
["signs"] = {["add"] = {["text"] = "▎"},
["change"] = {["text"] = "▎"},
["changedelete"] = {["text"] = "▎"},
["delete"] = {["text"] = ""},
["topdelete"] = {["text"] = ""},
["untracked"] = {["text"] = "▎"}}})


-- SECTION: highlight-undo
require("highlight-undo").setup({["duration"] = 500})


-- SECTION: lightbulb
local nvim_lightbulb = require("nvim-lightbulb")
nvim_lightbulb.setup({})
vim.api.nvim_create_autocmd({"CursorHold",
"CursorHoldI"}, {
  pattern = "*",
  callback = function()
    nvim_lightbulb.update_lightbulb()
  end,
})



-- SECTION: lsp-setup
vim.g.formatsave = false;

local attach_keymaps = function(client, bufnr)
  vim.keymap.set('n', "<leader>lgD", vim.lsp.buf.declaration, {buffer=bufnr, noremap=true, silent=true, desc="Go to declaration"})
  vim.keymap.set('n', "<leader>lgd", vim.lsp.buf.definition, {buffer=bufnr, noremap=true, silent=true, desc="Go to definition"})
  vim.keymap.set('n', "<leader>lgt", vim.lsp.buf.type_definition, {buffer=bufnr, noremap=true, silent=true, desc="Go to type"})
  vim.keymap.set('n', "<leader>lgi", vim.lsp.buf.implementation, {buffer=bufnr, noremap=true, silent=true, desc="List implementations"})
  vim.keymap.set('n', "<leader>lgr", vim.lsp.buf.references, {buffer=bufnr, noremap=true, silent=true, desc="List references"})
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
, {buffer=bufnr, noremap=true, silent=true, desc="Go to next diagnostic"})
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
, {buffer=bufnr, noremap=true, silent=true, desc="Go to previous diagnostic"})
  vim.keymap.set('n', "<leader>le", vim.diagnostic.open_float, {buffer=bufnr, noremap=true, silent=true, desc="Open diagnostic float"})
  vim.keymap.set('n', "<leader>lH", vim.lsp.buf.document_highlight, {buffer=bufnr, noremap=true, silent=true, desc="Document highlight"})
  vim.keymap.set('n', "<leader>lS", vim.lsp.buf.document_symbol, {buffer=bufnr, noremap=true, silent=true, desc="List document symbols"})
  vim.keymap.set('n', "<leader>lwa", vim.lsp.buf.add_workspace_folder, {buffer=bufnr, noremap=true, silent=true, desc="Add workspace folder"})
  vim.keymap.set('n', "<leader>lwr", vim.lsp.buf.remove_workspace_folder, {buffer=bufnr, noremap=true, silent=true, desc="Remove workspace folder"})
  vim.keymap.set('n', "<leader>lwl", function() vim.notify(vim.inspect(vim.lsp.buf.list_workspace_folders())) end, {buffer=bufnr, noremap=true, silent=true, desc="List workspace folders"})
  vim.keymap.set('n', "<leader>lws", vim.lsp.buf.workspace_symbol, {buffer=bufnr, noremap=true, silent=true, desc="List workspace symbols"})
  vim.keymap.set('n', "<leader>lh", vim.lsp.buf.hover, {buffer=bufnr, noremap=true, silent=true, desc="Trigger hover"})
  vim.keymap.set('n', "<leader>ls", vim.lsp.buf.signature_help, {buffer=bufnr, noremap=true, silent=true, desc="Signature help"})
  vim.keymap.set('n', "<leader>ln", vim.lsp.buf.rename, {buffer=bufnr, noremap=true, silent=true, desc="Rename symbol"})
  vim.keymap.set('n', "<leader>la", vim.lsp.buf.code_action, {buffer=bufnr, noremap=true, silent=true, desc="Code action"})
  vim.keymap.set('n', "<leader>lf", vim.lsp.buf.format, {buffer=bufnr, noremap=true, silent=true, desc="Format"})
  vim.keymap.set('n', "<leader>ltf", function() vim.b.disableFormatSave = not vim.b.disableFormatSave end, {buffer=bufnr, noremap=true, silent=true, desc="Toggle format on save"})
end


default_on_attach = function(client, bufnr)
  attach_keymaps(client, bufnr)
  
end

local capabilities = vim.lsp.protocol.make_client_capabilities()


capabilities = require('blink.cmp').get_lsp_capabilities()



-- SECTION: null_ls
require('null-ls').setup({["debounce"] = 250,
["debug"] = false,
["default_timeout"] = 5000,
["diagnostics_format"] = "[#{m}] #{s} (#{c})",
["on_attach"] = on_attach,
["sources"] = {require("null-ls").builtins.code_actions.gitsigns
}})


-- SECTION: nvim-dap
local dap = require("dap")
vim.fn.sign_define("DapBreakpoint", { text = "🛑", texthl = "ErrorMsg", linehl = "", numhl = "" })


-- SECTION: nvim-dap-ui
dap.listeners.after.event_initialized["dapui_config"] = function()
  require("dapui").open()
end
dap.listeners.before.event_terminated["dapui_config"] = function()
  require("dapui").close()
end
dap.listeners.before.event_exited["dapui_config"] = function()
  require("dapui").close()
end


-- SECTION: nvimBufferline
require("bufferline").setup({["highlights"] = {},
["options"] = {["always_show_bufferline"] = false,
["auto_toggle_bufferline"] = true,
["buffer_close_icon"] = " 󰅖 ",
["close_command"] = function(bufnum)
  require("bufdelete").bufdelete(bufnum, false)
end
,
["close_icon"] = "  ",
["color_icons"] = true,
["diagnostics"] = "nvim_lsp",
["diagnostics_indicator"] = function(count, level, diagnostics_dict, context)
  local s = " "
    for e, n in pairs(diagnostics_dict) do
      local sym = e == "error" and "   "
        or (e == "warning" and "   " or "  " )
      s = s .. n .. sym
    end
  return s
end
,
["diagnostics_update_in_insert"] = false,
["duplicates_across_groups"] = true,
["enforce_regular_tabs"] = false,
["hover"] = {["delay"] = 200,
["enabled"] = true,
["reveal"] = {"close"}},
["indicator"] = {["style"] = "underline"},
["left_mouse_command"] = "buffer %d",
["left_trunc_marker"] = "",
["max_name_length"] = 18,
["max_prefix_length"] = 15,
["mode"] = "buffers",
["modified_icon"] = "● ",
["move_wraps_at_ends"] = false,
["numbers"] = function(opts)
  return string.format('%s·%s', opts.raise(opts.id), opts.lower(opts.ordinal))
end
,
["offsets"] = {{["filetype"] = "NvimTree",
["highlight"] = "Directory",
["separator"] = true,
["text"] = "File Explorer"},
{["filetype"] = "neo-tree",
["highlight"] = "Directory",
["separator"] = true,
["text"] = "File Explorer"},
{["filetype"] = "snacks_layout_container",
["highlight"] = "Directory",
["separator"] = true,
["text"] = "File Explorer"}},
["persist_buffer_sort"] = true,
["right_mouse_command"] = "vertical sbuffer %d",
["right_trunc_marker"] = "",
["separator_style"] = "thin",
["show_buffer_close_icons"] = false,
["show_buffer_icons"] = true,
["show_close_icon"] = false,
["show_duplicate_prefix"] = true,
["show_tab_indicators"] = true,
["sort_by"] = "extension",
["style_preset"] = require('bufferline').style_preset.default,
["tab_size"] = 18,
["themable"] = true,
["truncate_names"] = true}})


-- SECTION: snacks-nvim
require("snacks").setup({["bigfile"] = {["enabled"] = true},
["dashboard"] = {["enabled"] = false},
["dim"] = {["enabled"] = true},
["explorer"] = {["enabled"] = true},
["indent"] = {["enabled"] = true},
["input"] = {["enabled"] = true},
["lazygit"] = {["enabled"] = true},
["notifier"] = {["enabled"] = true},
["picker"] = {["enabled"] = true},
["quickfile"] = {["enabled"] = true},
["rename"] = {["enabled"] = true},
["scope"] = {["enabled"] = true},
["scroll"] = {["enabled"] = true},
["statuscolumn"] = {["enabled"] = true},
["terminal"] = {["enabled"] = true,
["win"] = {["bo"] = {["buflisted"] = false}}},
["toggle"] = {["enabled"] = true},
["words"] = {["enabled"] = true},
["zen"] = {["enabled"] = true}});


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


-- SECTION: whichkey
local wk = require("which-key")
wk.setup ({["notify"] = true,
["preset"] = "modern",
["replace"] = {["<cr>"] = "RETURN",
["<leader>"] = "SPACE",
["<space>"] = "SPACE",
["<tab>"] = "TAB"},
["win"] = {["border"] = "rounded"}})
wk.add({{{ '<leader>b', desc = '+Buffer' }},
{{ '<leader>bm', desc = 'BufferLineMove' }},
{{ '<leader>bs', desc = 'BufferLineSort' }},
{{ '<leader>bsi', desc = 'BufferLineSortById' }},
{{ '<leader>h', desc = '+Gitsigns' }}})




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


-- SECTION: dashboard
local alpha = require("alpha")
local dashboard = require("alpha.themes.dashboard")

local logo = [[

███████╗██╗   ██╗ █████╗ ███████╗ ██████╗
██╔════╝██║   ██║██╔══██╗╚══███╔╝██╔═══██╗
███████╗██║   ██║███████║  ███╔╝ ██║   ██║
╚════██║██║   ██║██╔══██║ ███╔╝  ██║   ██║
███████║╚██████╔╝██║  ██║███████╗╚██████╔╝
╚══════╝ ╚═════╝ ╚═╝  ╚═╝╚══════╝ ╚═════╝

]]

dashboard.section.header.val = vim.split(logo, "\n")
dashboard.section.header.opts.hl = "AlphaHeader"

dashboard.section.buttons.val = {
  dashboard.button("f", "  Find File", "<cmd>lua require('snacks').picker.files()<cr>"),
  dashboard.button("g", "  Find Text", "<cmd>lua require('snacks').picker.grep()<cr>"),
  dashboard.button("r", "  Recent Files", "<cmd>lua require('snacks').picker.recent()<cr>"),
  dashboard.button("e", "  Explorer", "<cmd>lua require('mini.files').open()<cr>"),
  dashboard.button("c", "  Config", "<cmd>lua require('snacks').picker.files({ cwd = vim.fn.stdpath('config') })<cr>"),
  dashboard.button("s", "  Restore Session", "<cmd>lua require('mini.sessions').read()<cr>"),
  dashboard.button("q", "  Quit", "<cmd>qa<cr>"),
}

for _, button in ipairs(dashboard.section.buttons.val) do
  button.opts.hl = "AlphaButtons"
  button.opts.hl_shortcut = "AlphaShortcut"
end

dashboard.opts.layout[1].val = 8
alpha.setup(dashboard.opts)


-- SECTION: extra-plugins
package.preload["lazy.stats"] = function()
  return {
    stats = function()
      return {
        count = 0,
        loaded = 0,
        startuptime = 0,
      }
    end,
  }
end

package.preload["lazy.status"] = function()
  return {
    has_updates = function()
      return false
    end,
    updates = function()
      return ""
    end,
  }
end

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"
vim.o.laststatus = 3

local function map(mode, lhs, rhs, desc, opts)
  opts = opts or {}
  opts.desc = desc
  vim.keymap.set(mode, lhs, rhs, opts)
end

local function command(cmd)
  return function()
    vim.cmd(cmd)
  end
end

local function has(module)
  local ok = pcall(require, module)
  return ok
end

local Snacks = require("snacks")
local uv = vim.uv or vim.loop
Snacks.config.terminal = vim.tbl_deep_extend("force", Snacks.config.terminal or {}, {
  win = { bo = { buflisted = false } },
})

local function picker(method, opts)
  return function()
    local fn = Snacks.picker and Snacks.picker[method]
    if fn then
      fn(opts or {})
    else
      vim.notify("Snacks picker '" .. method .. "' is unavailable", vim.log.levels.WARN)
    end
  end
end

local function trouble(mode)
  return function()
    vim.cmd("Trouble " .. mode .. " toggle")
  end
end

local function trouble_cmd(cmd)
  return function()
    vim.cmd(cmd)
  end
end

local function open_root_terminal(cmd)
  local root = Snacks.git.get_root() or uv.cwd()
  if cmd then
    Snacks.terminal(cmd, { cwd = root })
  else
    Snacks.terminal(nil, { cwd = root })
  end
end

local autoformat_global = true
local autoformat_buffer = {}

local function format(buf, injected)
  buf = buf or vim.api.nvim_get_current_buf()
  local ok, conform = pcall(require, "conform")
  if ok then
    if injected then
      conform.format({ bufnr = buf, formatters = { "injected" }, timeout_ms = 3000 })
    else
      conform.format({ bufnr = buf, timeout_ms = 3000, lsp_format = "fallback" })
    end
    return
  end
  vim.lsp.buf.format({ bufnr = buf })
end

vim.api.nvim_create_autocmd("BufWritePre", {
  group = vim.api.nvim_create_augroup("lazyvim-like-format", { clear = true }),
  callback = function(args)
    if autoformat_global and autoformat_buffer[args.buf] ~= false then
      format(args.buf)
    end
  end,
})

local function toggle_bool(opt, on, off)
  local value = vim.opt_local[opt]:get()
  if value == on then
    vim.opt_local[opt] = off
  else
    vim.opt_local[opt] = on
  end
end

local function buffer_delete(force)
  if Snacks.bufdelete then
    Snacks.bufdelete(0, { force = force or false })
  else
    vim.cmd(force and "bdelete!" or "bdelete")
  end
end

local function toggle_zoom()
  local win = vim.api.nvim_get_current_win()
  if vim.t.lazyvim_zoom_win and vim.api.nvim_win_is_valid(vim.t.lazyvim_zoom_win) then
    vim.cmd(vim.t.lazyvim_zoom_restore)
    vim.t.lazyvim_zoom_win = nil
    vim.t.lazyvim_zoom_restore = nil
  else
    vim.t.lazyvim_zoom_win = win
    vim.t.lazyvim_zoom_restore = vim.fn.winrestcmd()
    vim.cmd("wincmd |")
    vim.cmd("wincmd _")
  end
end

require("mini.icons").setup({})

require("smear_cursor").setup({
  stiffness = 0.8,
  trailing_stiffness = 0.5,
  distance_stop_animating = 0.5,
})

require("mini.pairs").setup({
  modes = { insert = true, command = true, terminal = false },
  skip_next = [=[[%w%%%'%[%%"%.%`%$]]=],
  skip_ts = { "string" },
  skip_unbalanced = true,
  markdown = true,
})
local luasnip = require("luasnip")
require("luasnip.loaders.from_vscode").lazy_load()
luasnip.config.setup({
  history = true,
  delete_check_events = "TextChanged",
})
require("mini.ai").setup({ n_lines = 500 })
require("mini.surround").setup()
require("flash").setup({})
require("trouble").setup({
  modes = {
    lsp = {
      win = { position = "right" },
    },
  },
})
require("todo-comments").setup({})
require("mini.comment").setup({})
require("mini.move").setup({})
require("mini.operators").setup({})
require("mini.splitjoin").setup({})
require("mini.bracketed").setup({})
require("mini.animate").setup({
  open = { enable = false },
  close = { enable = false },
})
require("mini.align").setup({})
require("mini.trailspace").setup({})
require("mini.visits").setup({})
require("mini.hipatterns").setup({
  highlighters = {
    hex_color = require("mini.hipatterns").gen_highlighter.hex_color(),
  },
})
require("harpoon"):setup({})
require("hardtime").setup({ enabled = true })
require("mini.sessions").setup({
  autoread = false,
  autowrite = true,
  directory = vim.fn.stdpath("data") .. "/sessions",
})
require("grug-far").setup({ headerMaxWidth = 80 })
require("project").setup({
  manual_mode = false,
  detection_methods = { "lsp", "pattern" },
  patterns = { ".git", "flake.nix", "devbox.json", "pixi.toml", "package.json", "pyproject.toml", "go.mod", "Cargo.toml" },
  silent_chdir = true,
  scope_chdir = "global",
})
require("bqf").setup({})
require("overseer").setup({})
require("outline").setup({
  outline_window = {
    position = "right",
    width = 28,
    auto_jump = false,
    show_numbers = false,
    show_relative_numbers = false,
  },
  preview_window = {
    auto_preview = false,
  },
  symbols = {
    follow_cursor = true,
  },
})
require("ufo").setup({
  provider_selector = function(_, _, _)
    return { "treesitter", "indent" }
  end,
})
require("treesitter-context").setup({
  enable = true,
  max_lines = 3,
  multiline_threshold = 2,
  trim_scope = "outer",
})
require("refactoring").setup({})
require("neogen").setup({ snippet_engine = "luasnip" })
require("neotest").setup({
  adapters = {
    require("neotest-python")({
      dap = { justMyCode = false },
      runner = "pytest",
    }),
    require("neotest-go")({
      experimental = { test_table = true },
      args = { "-count=1" },
    }),
    require("neotest-rust")({
      args = { "--no-capture" },
      dap_adapter = "lldb",
    }),
  },
  summary = { open = "botright vsplit | vertical resize 45" },
  output = { open_on_run = false },
  output_panel = { open = "botright split | resize 12" },
  quickfix = { open = false },
})
require("noice").setup({
  notify = { enabled = false },
  -- Neovim 0.12's message UI path currently makes noice unstable/crashy.
  -- Keep noice for cmdline/LSP popups, but leave normal messages native.
  messages = { enabled = false },
  lsp = {
    override = {
      ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
      ["vim.lsp.util.stylize_markdown"] = true,
    },
  },
  routes = {
    {
      filter = {
        event = "msg_show",
        any = {
          { find = "%d+L, %d+B" },
          { find = "; after #%d+" },
          { find = "; before #%d+" },
        },
      },
      view = "mini",
    },
  },
  presets = {
    bottom_search = true,
    command_palette = true,
    long_message_to_split = true,
  },
})

require("conform").setup({
  default_format_opts = {
    timeout_ms = 3000,
    async = false,
    quiet = false,
    lsp_format = "fallback",
  },
  formatters_by_ft = {
    lua = { "stylua" },
    nix = { "alejandra" },
    python = { "ruff_format" },
    rust = { "rustfmt" },
    go = { "gofumpt" },
    sh = { "shfmt" },
    bash = { "shfmt" },
    zsh = { "shfmt" },
  },
  formatters = {
    injected = { options = { ignore_errors = true } },
  },
})
require("lint").linters_by_ft = {
  python = { "ruff" },
  sh = { "shellcheck" },
  bash = { "shellcheck" },
  zsh = { "shellcheck" },
}
vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
  callback = function()
    require("lint").try_lint()
  end,
})
require("nvim-dap-virtual-text").setup({})
require("lazydev").setup({
  library = {
    { path = "${3rd}/luv/library", words = { "vim%.uv" } },
    { path = "snacks.nvim", words = { "Snacks" } },
    { path = "nvim-lspconfig", words = { "lspconfig.settings" } },
  },
})
vim.o.autoread = true
vim.o.foldcolumn = "1"
vim.o.foldlevel = 99
vim.o.foldlevelstart = 99
vim.o.foldenable = true

require("snacks").statuscolumn.setup()

require("render-markdown").setup({
  enabled = true,
  render_modes = { "n", "c", "t" },
  heading = {
    sign = false,
    icons = { "󰲡 ", "󰲣 ", "󰲥 ", "󰲧 ", "󰲩 ", "󰲫 " },
  },
  code = {
    sign = false,
    width = "block",
    right_pad = 1,
  },
  dash = { width = 80 },
  bullet = { right_pad = 1 },
})

require("diffview").setup({
  enhanced_diff_hl = true,
})

local dap = require("dap")
local dapui_ok, dapui = pcall(require, "dapui")
if dapui_ok then
  dap.listeners.after.event_initialized["dapui_config"] = function()
    dapui.open()
  end
  dap.listeners.before.event_terminated["dapui_config"] = function()
    dapui.close()
  end
  dap.listeners.before.event_exited["dapui_config"] = function()
    dapui.close()
  end
end

dap.adapters.python = {
  type = "executable",
  command = "debugpy-adapter",
}
dap.configurations.python = {
  {
    type = "python",
    request = "launch",
    name = "Launch file",
    program = "${file}",
    pythonPath = function()
      return vim.fn.exepath("python3") ~= "" and vim.fn.exepath("python3") or "python"
    end,
  },
  {
    type = "python",
    request = "launch",
    name = "Pytest current file",
    module = "pytest",
    args = { vim.fn.expand("%") },
    justMyCode = false,
  },
}

dap.adapters.go = {
  type = "server",
  port = "${port}",
  executable = {
    command = "dlv",
    args = { "dap", "-l", "127.0.0.1:${port}" },
  },
}
dap.configurations.go = {
  {
    type = "go",
    name = "Debug file",
    request = "launch",
    program = "${file}",
  },
  {
    type = "go",
    name = "Debug package",
    request = "launch",
    program = "${fileDirname}",
  },
  {
    type = "go",
    name = "Debug test",
    request = "launch",
    mode = "test",
    program = "${file}",
  },
}

dap.adapters.lldb = {
  type = "executable",
  command = "lldb-dap",
  name = "lldb",
}
local lldb_config = {
  {
    name = "Launch executable",
    type = "lldb",
    request = "launch",
    program = function()
      return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
    end,
    cwd = "${workspaceFolder}",
    stopOnEntry = false,
    args = {},
  },
}
dap.configurations.c = lldb_config
dap.configurations.cpp = lldb_config

require("mini.files").setup({
  windows = {
    preview = true,
    width_focus = 30,
    width_preview = 50,
  },
  options = {
    use_as_default_explorer = false,
    permanent_delete = false,
  },
})

vim.opt.winborder = "rounded"

vim.diagnostic.config({
  virtual_text = false,
  float = { border = "rounded", source = "if_many" },
  underline = true,
  signs = true,
  severity_sort = true,
  update_in_insert = false,
})

vim.api.nvim_create_autocmd("CursorHold", {
  callback = function()
    vim.diagnostic.open_float(nil, { focus = false })
  end,
})

local hover_opts = {
  border = "rounded",
  max_width = 72,
  max_height = 20,
  silent = true,
  focusable = false,
  close_events = { "CursorMoved", "InsertEnter", "BufHidden" },
}

local signature_opts = {
  border = "rounded",
  max_width = 72,
  max_height = 16,
  silent = true,
  focusable = false,
  close_events = { "CursorMoved", "BufHidden", "InsertLeave" },
}

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if not client then return end
    if client:supports_method("textDocument/inlayHint") then
      vim.lsp.inlay_hint.enable(true, { bufnr = args.buf })
    end
  end,
})

-- Neovim 0.12 removed vim.lsp.with(), and hover/signature help no longer go
-- through vim.lsp.handlers, so pass the window options to the functions.
local buf_hover, buf_signature_help = vim.lsp.buf.hover, vim.lsp.buf.signature_help
vim.lsp.buf.hover = function(opts)
  return buf_hover(vim.tbl_extend("force", hover_opts, opts or {}))
end
vim.lsp.buf.signature_help = function(opts)
  return buf_signature_help(vim.tbl_extend("force", signature_opts, opts or {}))
end

-- gopls also serves Go templates; give *.gotmpl files that filetype.
vim.filetype.add({ extension = { gotmpl = "gotmpl" } })

local wk = require("which-key")
wk.add({
  { "<leader><tab>", group = "tabs" },
  { "<leader>b", group = "buffer" },
  { "<leader>h", group = "harpoon" },
  { "<leader>c", group = "code" },
  { "<leader>cp", group = "swap" },
  { "<leader>cR", group = "rust" },
  { "<leader>d", group = "debug" },
  { "<leader>dp", group = "profiler" },
  { "<leader>f", group = "file/find" },
  { "<leader>g", group = "git" },
  { "<leader>gh", group = "hunks" },
  { "<leader>o", group = "open/outline/tasks" },
  { "<leader>q", group = "quit/session" },
  { "<leader>r", group = "refactor" },
  { "<leader>s", group = "search" },
  { "<leader>sn", group = "noice" },
  { "<leader>t", group = "test" },
  { "<leader>u", group = "ui" },
  { "<leader>w", group = "window" },
  { "<leader>x", group = "diagnostics/quickfix" },
  { "[", group = "prev" },
  { "]", group = "next" },
  { "g", group = "goto" },
  { "gs", group = "surround" },
})

map({ "i", "n", "s" }, "<esc>", function()
  vim.cmd("noh")
  return "<esc>"
end, "Escape and Clear hlsearch", { expr = true })

map({ "i", "x", "n", "s" }, "<C-s>", function()
  vim.cmd("silent! write")
end, "Save File")
map({ "i", "s" }, "<C-l>", function()
  if luasnip.expand_or_jumpable() then
    luasnip.expand_or_jump()
  end
end, "Snippet Jump Forward")
map({ "i", "s" }, "<C-h>", function()
  if luasnip.jumpable(-1) then
    luasnip.jump(-1)
  end
end, "Snippet Jump Backward")

map("n", "<C-h>", "<C-w>h", "Go to Left Window")
map("n", "<C-j>", "<C-w>j", "Go to Lower Window")
map("n", "<C-k>", "<C-w>k", "Go to Upper Window")
map("n", "<C-l>", "<C-w>l", "Go to Right Window")
map("n", "<C-Up>", command("resize +2"), "Increase Window Height")
map("n", "<C-Down>", command("resize -2"), "Decrease Window Height")
map("n", "<C-Left>", command("vertical resize -2"), "Decrease Window Width")
map("n", "<C-Right>", command("vertical resize +2"), "Increase Window Width")
map("n", "<leader><tab>f", "<cmd>BufferLineGoToBuffer 1<cr>", "First Buffer")
map("n", "<leader><tab>l", "<cmd>lua require('bufferline').go_to(-1, true)<cr>", "Last Buffer")
map("n", "<leader><tab><tab>", "<cmd>enew<cr>", "New Buffer")
map("n", "<leader><tab>]", "<cmd>BufferLineCycleNext<cr>", "Next Buffer")
map("n", "<leader><tab>[", "<cmd>BufferLineCyclePrev<cr>", "Prev Buffer")
map("n", "<leader><tab>d", "<cmd>bd<cr>", "Close Buffer")

map("n", "<S-h>", "<cmd>BufferLineCyclePrev<cr>", "Prev Buffer")
map("n", "<S-l>", "<cmd>BufferLineCycleNext<cr>", "Next Buffer")
map("n", "[b", "<cmd>BufferLineCyclePrev<cr>", "Prev Buffer")
map("n", "]b", "<cmd>BufferLineCycleNext<cr>", "Next Buffer")
map("n", "[B", "<cmd>BufferLineMovePrev<cr>", "Move buffer prev")
map("n", "]B", "<cmd>BufferLineMoveNext<cr>", "Move buffer next")

map("n", "K", function()
  vim.lsp.buf.hover(hover_opts)
end, "Hover")
map("n", "gd", vim.lsp.buf.definition, "Goto Definition")
map("n", "gr", vim.lsp.buf.references, "References")
map("n", "gI", vim.lsp.buf.implementation, "Goto Implementation")
map("n", "gy", vim.lsp.buf.type_definition, "Goto Type Definition")
map("n", "gD", vim.lsp.buf.declaration, "Goto Declaration")
map("n", "gK", vim.lsp.buf.signature_help, "Signature Help")
map("i", "<C-k>", vim.lsp.buf.signature_help, "Signature Help")
map({ "n", "x" }, "<leader>ca", vim.lsp.buf.code_action, "Code Action")
map("n", "<leader>cr", vim.lsp.buf.rename, "Rename")
map("n", "<leader>cl", command("LspInfo"), "Lsp Info")
map("n", "<leader>cd", function()
  vim.diagnostic.open_float(nil, { border = "rounded", scope = "line" })
end, "Line Diagnostics")
map("n", "[d", vim.diagnostic.goto_prev, "Prev Diagnostic")
map("n", "]d", vim.diagnostic.goto_next, "Next Diagnostic")
map("n", "]e", function()
  vim.diagnostic.goto_next({ severity = vim.diagnostic.severity.ERROR })
end, "Next Error")
map("n", "[e", function()
  vim.diagnostic.goto_prev({ severity = vim.diagnostic.severity.ERROR })
end, "Prev Error")
map("n", "]w", function()
  vim.diagnostic.goto_next({ severity = vim.diagnostic.severity.WARN })
end, "Next Warning")
map("n", "[w", function()
  vim.diagnostic.goto_prev({ severity = vim.diagnostic.severity.WARN })
end, "Prev Warning")

map({ "n", "x" }, "s", function() require("flash").jump() end, "Flash")
map({ "n", "o", "x" }, "S", function() require("flash").treesitter() end, "Flash Treesitter")
map("o", "r", function() require("flash").remote() end, "Remote Flash")
map({ "o", "x" }, "R", function() require("flash").treesitter_search() end, "Treesitter Search")
map("c", "<C-s>", function() require("flash").toggle() end, "Toggle Flash Search")
map({ "n", "o", "x" }, "<C-Space>", function()
  require("flash").treesitter({
    actions = {
      ["<C-Space>"] = "next",
      ["<BS>"] = "prev",
    },
  })
end, "Treesitter Incremental Selection")


map("n", "<leader><space>", picker("files"), "Find Files (Root Dir)")
map("n", "<leader>,", picker("buffers"), "Buffers")
map("n", "<leader>/", picker("grep"), "Grep (Root Dir)")
map("n", "<leader>:", picker("command_history"), "Command History")
map("n", "<leader>.", function() Snacks.scratch() end, "Toggle Scratch Buffer")
map("n", "<leader>S", function() Snacks.scratch.select() end, "Select Scratch Buffer")
local function mini_files_open(path)
  local mf = require("mini.files")
  if not mf.close() then mf.open(path) end
end
map("n", "<leader>e", function()
  local path = vim.api.nvim_buf_get_name(0)
  mini_files_open(vim.fn.filereadable(path) == 1 and path or vim.fn.getcwd())
end, "Explorer")
map("n", "<leader>E", function() mini_files_open(vim.fn.getcwd()) end, "Explorer (cwd)")
map("n", "<leader>ff", picker("files"), "Find Files (Root Dir)")
map("n", "<leader>fF", picker("files", { cwd = false }), "Find Files (cwd)")
map("n", "<leader>fg", picker("git_files"), "Find Files (git-files)")
map("n", "<leader>fr", picker("recent"), "Recent")
map("n", "<leader>fR", picker("recent", { filter = { cwd = true } }), "Recent (cwd)")
map("n", "<leader>fb", picker("buffers"), "Buffers")
map("n", "<leader>fB", picker("buffers", { all = true }), "Buffers (all)")
map("n", "<leader>fc", picker("files", { cwd = vim.fn.stdpath("config") }), "Find Config File")
map("n", "<leader>fe", function()
  local path = vim.api.nvim_buf_get_name(0)
  mini_files_open(vim.fn.filereadable(path) == 1 and path or vim.fn.getcwd())
end, "Explorer")
map("n", "<leader>fE", function() mini_files_open(vim.fn.getcwd()) end, "Explorer (cwd)")
map("n", "<leader>fp", picker("projects"), "Projects")
map("n", "<leader>fT", function() Snacks.terminal(nil, { cwd = vim.loop.cwd() }) end, "Terminal (cwd)")
map("n", "<leader>ft", function() Snacks.terminal() end, "Terminal (Root Dir)")
map("n", "-", function()
  local path = vim.api.nvim_buf_get_name(0)
  mini_files_open(vim.fn.filereadable(path) == 1 and path or vim.fn.getcwd())
end, "Explorer")
map({ "n", "t" }, "<C-/>", function() Snacks.terminal() end, "Terminal (Root Dir)")
map({ "n", "t" }, "<C-_>", function() Snacks.terminal() end, "which_key_ignore")

map("n", "<leader>sg", picker("grep"), "Grep (Root Dir)")
map("n", "<leader>sG", picker("grep", { cwd = false }), "Grep (cwd)")
map({ "n", "x" }, "<leader>sw", picker("grep_word"), "Visual selection or word (Root Dir)")
map({ "n", "x" }, "<leader>sW", picker("grep_word", { cwd = false }), "Visual selection or word (cwd)")
map("n", "<leader>sb", picker("lines"), "Buffer Lines")
map("n", "<leader>sB", picker("grep_buffers"), "Grep Open Buffers")
map("n", "<leader>sc", picker("command_history"), "Command History")
map("n", "<leader>sC", picker("commands"), "Commands")
map("n", "<leader>sd", picker("diagnostics"), "Diagnostics")
map("n", "<leader>sD", picker("diagnostics_buffer"), "Buffer Diagnostics")
map("n", "<leader>sh", picker("help"), "Help Pages")
map("n", "<leader>sH", picker("highlights"), "Highlights")
map("n", "<leader>sj", picker("jumps"), "Jumps")
map("n", "<leader>sk", picker("keymaps"), "Keymaps")
map("n", "<leader>sl", picker("loclist"), "Location List")
map("n", "<leader>sm", picker("marks"), "Marks")
map("n", "<leader>sq", picker("qflist"), "Quickfix List")
map("n", "<leader>sR", picker("resume"), "Resume")
map("n", "<leader>sr", function()
  require("grug-far").open({
    transient = true,
    prefills = {
      filesFilter = (vim.bo.buftype == "" and vim.fn.expand("%:e") ~= "") and ("*." .. vim.fn.expand("%:e")) or nil,
    },
  })
end, "Search and Replace")
map("n", "<leader>s\"", picker("registers"), "Registers")
map("n", "<leader>s/", picker("search_history"), "Search History")
map("n", "<leader>ss", picker("lsp_symbols"), "LSP Symbols")
map("n", "<leader>sS", picker("lsp_workspace_symbols"), "LSP Workspace Symbols")

map("n", "<leader>gd", picker("git_diff"), "Git Diff (hunks)")
map("n", "<leader>gD", "<cmd>DiffviewOpen<cr>", "Git Diff (origin)")
map("n", "<leader>gs", picker("git_status"), "Git Status")
map("n", "<leader>gL", picker("git_log"), "Git Log (cwd)")
map("n", "<leader>gl", picker("git_log_file"), "Git Log")
map("n", "<leader>gb", function() require("gitsigns").blame_line({ full = true }) end, "Git Blame Line")
map("n", "<leader>gf", "<cmd>DiffviewFileHistory %<cr>", "Git Current File History")
map("n", "<leader>gg", function() Snacks.lazygit() end, "LazyGit")
map({ "n", "x" }, "<leader>gB", function() Snacks.gitbrowse() end, "Git Browse")
map({ "n", "x" }, "<leader>gY", function()
  vim.fn.setreg("+", vim.fn.expand("<cfile>"))
end, "Git Browse (copy)")

map("n", "[h", function()
  if vim.wo.diff then
    vim.cmd.normal({ "[c", bang = true })
  else
    require("gitsigns").nav_hunk("prev")
  end
end, "Prev Hunk")
map("n", "]h", function()
  if vim.wo.diff then
    vim.cmd.normal({ "]c", bang = true })
  else
    require("gitsigns").nav_hunk("next")
  end
end, "Next Hunk")
map("n", "[H", function() require("gitsigns").nav_hunk("first") end, "First Hunk")
map("n", "]H", function() require("gitsigns").nav_hunk("last") end, "Last Hunk")
map({ "n", "x" }, "<leader>ghs", ":Gitsigns stage_hunk<CR>", "Stage Hunk")
map({ "n", "x" }, "<leader>ghr", ":Gitsigns reset_hunk<CR>", "Reset Hunk")
map("n", "<leader>ghS", function() require("gitsigns").stage_buffer() end, "Stage Buffer")
map("n", "<leader>ghu", function() require("gitsigns").undo_stage_hunk() end, "Undo Stage Hunk")
map("n", "<leader>ghR", function() require("gitsigns").reset_buffer() end, "Reset Buffer")
map("n", "<leader>ghp", function() require("gitsigns").preview_hunk_inline() end, "Preview Hunk Inline")
map("n", "<leader>ghb", function() require("gitsigns").blame_line({ full = true }) end, "Blame Line")
map("n", "<leader>ghB", function() require("gitsigns").blame() end, "Blame Buffer")
map("n", "<leader>ghd", function() require("gitsigns").diffthis() end, "Diff This")
map("n", "<leader>ghD", function() require("gitsigns").diffthis("~") end, "Diff This ~")
map({ "o", "x" }, "ih", ":<C-U>Gitsigns select_hunk<CR>", "GitSigns Select Hunk")

map("n", "<leader>xx", trouble("diagnostics"), "Diagnostics (Trouble)")
map("n", "<leader>xX", trouble_cmd("Trouble diagnostics toggle filter.buf=0"), "Buffer Diagnostics (Trouble)")
map("n", "<leader>cs", trouble("symbols"), "Symbols (Trouble)")
map("n", "<leader>cS", trouble("lsp"), "LSP references/definitions/... (Trouble)")
map("n", "<leader>xL", trouble("loclist"), "Location List (Trouble)")
map("n", "<leader>xQ", trouble("qflist"), "Quickfix List (Trouble)")
map("n", "[q", function()
  if require("trouble").is_open() then
    require("trouble").prev({ skip_groups = true, jump = true })
  else
    vim.cmd.cprev()
  end
end, "Previous Trouble/Quickfix Item")
map("n", "]q", function()
  if require("trouble").is_open() then
    require("trouble").next({ skip_groups = true, jump = true })
  else
    vim.cmd.cnext()
  end
end, "Next Trouble/Quickfix Item")

map("n", "]t", function() require("todo-comments").jump_next() end, "Next Todo Comment")
map("n", "[t", function() require("todo-comments").jump_prev() end, "Previous Todo Comment")
map("n", "<leader>xt", "<cmd>Trouble todo toggle<cr>", "Todo (Trouble)")
map("n", "<leader>xT", "<cmd>Trouble todo toggle filter={tag={TODO,FIX,FIXME}}<cr>", "Todo/Fix/Fixme (Trouble)")
map("n", "<leader>st", picker("todo_comments"), "Todo")
map("n", "<leader>sT", picker("todo_comments", { keywords = { "TODO", "FIX", "FIXME" } }), "Todo/Fix/Fixme")

local harpoon = require("harpoon")
map("n", "<leader>ha", function() harpoon:list():add() end, "Harpoon Add")
map("n", "<leader>hh", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end, "Harpoon Menu")
map("n", "<leader>1", function() harpoon:list():select(1) end, "Harpoon 1")
map("n", "<leader>2", function() harpoon:list():select(2) end, "Harpoon 2")
map("n", "<leader>3", function() harpoon:list():select(3) end, "Harpoon 3")
map("n", "<leader>4", function() harpoon:list():select(4) end, "Harpoon 4")

map("n", "<leader>bd", function() buffer_delete(false) end, "Delete Buffer")
map("n", "<leader>bD", function() buffer_delete(true) end, "Delete Buffer and Window")
map("n", "<leader>bo", function()
  local current = vim.api.nvim_get_current_buf()
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if vim.api.nvim_buf_is_loaded(buf) and buf ~= current and vim.bo[buf].buflisted then
      if Snacks.bufdelete then
        Snacks.bufdelete(buf)
      else
        vim.cmd("bdelete " .. buf)
      end
    end
  end
end, "Delete Other Buffers")
map("n", "<leader>bb", "<C-^>", "Switch to Other Buffer")
map("n", "<leader>`", "<C-^>", "Switch to Other Buffer")
map("n", "<leader>bp", "<cmd>BufferLineTogglePin<cr>", "Toggle Pin")
map("n", "<leader>bP", "<cmd>BufferLineGroupClose ungrouped<cr>", "Delete Non-Pinned Buffers")
map("n", "<leader>br", "<cmd>BufferLineCloseRight<cr>", "Delete Buffers to the Right")
map("n", "<leader>bl", "<cmd>BufferLineCloseLeft<cr>", "Delete Buffers to the Left")
map("n", "<leader>bj", "<cmd>BufferLinePick<cr>", "Pick Buffer")

map("n", "<leader>qs", function() require("mini.sessions").read() end, "Restore Session")
map("n", "<leader>qS", function() require("mini.sessions").select() end, "Select Session")
map("n", "<leader>ql", function() require("mini.sessions").read() end, "Restore Last Session")
map("n", "<leader>qd", function() require("mini.sessions").stop_autosave() end, "Don't Save Current Session")
map("n", "<leader>qq", command("qa"), "Quit All")
map("n", "<leader>oO", command("Outline"), "Outline")
map("n", "<leader>oo", function() require("overseer").toggle() end, "Task List")
map("n", "<leader>or", function() require("overseer").run_template() end, "Run Task")
map("n", "<leader>oq", function() require("overseer").quick_action() end, "Task Action")
map("n", "<leader>ou", command("UndotreeToggle"), "Undo Tree")

map("n", "<leader>cf", function() format() end, "Format")
map({ "n", "x" }, "<leader>cF", function() format(0, true) end, "Format Injected Langs")
map("n", "<leader>cc", function() if vim.lsp.codelens then vim.lsp.codelens.run() end end, "Run Codelens")
map("n", "<leader>cC", function() if vim.lsp.codelens then vim.lsp.codelens.refresh() end end, "Refresh & Display Codelens")

map("n", "<leader>fn", function() vim.cmd("enew") end, "New File")
map("n", "<leader>tt", function() require("neotest").run.run() end, "Run Nearest Test")
map("n", "<leader>tT", function() require("neotest").run.run(vim.fn.expand("%")) end, "Run File Tests")
map("n", "<leader>ta", function() require("neotest").run.attach() end, "Attach To Test")
map("n", "<leader>td", function() require("neotest").run.run({ strategy = "dap" }) end, "Debug Nearest Test")
map("n", "<leader>tD", function() require("neotest").run.run({ vim.fn.expand("%"), strategy = "dap" }) end, "Debug File Tests")
map("n", "<leader>tl", function() require("neotest").run.run_last() end, "Run Last Test")
map("n", "<leader>to", function() require("neotest").output.open({ enter = true, auto_close = true }) end, "Test Output")
map("n", "<leader>tO", function() require("neotest").output_panel.toggle() end, "Test Output Panel")
map("n", "<leader>ts", function() require("neotest").summary.toggle() end, "Test Summary")
map("n", "<leader>tw", function() require("neotest").watch.toggle(vim.fn.expand("%")) end, "Test Watch File")
map("n", "<leader>tv", function() require("neotest").jump.prev({ status = "failed" }) end, "Prev Failed Test")
map("n", "<leader>tn", function() require("neotest").jump.next({ status = "failed" }) end, "Next Failed Test")
map("n", "<leader>re", function() require("refactoring").refactor("Extract Function") end, "Extract Function")
map("x", "<leader>re", function() require("refactoring").refactor("Extract Function") end, "Extract Function")
map("x", "<leader>rf", function() require("refactoring").refactor("Extract Function To File") end, "Extract Function To File")
map("x", "<leader>rv", function() require("refactoring").refactor("Extract Variable") end, "Extract Variable")
map({ "n", "x" }, "<leader>ri", function() require("refactoring").refactor("Inline Variable") end, "Inline Variable")
map("n", "<leader>rI", function() require("refactoring").refactor("Inline Function") end, "Inline Function")
map("n", "<leader>rb", function() require("refactoring").refactor("Extract Block") end, "Extract Block")
map("n", "<leader>rB", function() require("refactoring").refactor("Extract Block To File") end, "Extract Block To File")
map("n", "<leader>cn", function() require("neogen").generate() end, "Generate Annotations")
map("n", "<leader>db", function() require("dap").toggle_breakpoint() end, "Toggle Breakpoint")
map("n", "<leader>dB", function() require("dap").set_breakpoint(vim.fn.input("Breakpoint condition: ")) end, "Breakpoint Condition")
map("n", "<leader>dc", function() require("dap").continue() end, "Continue")
map("n", "<leader>dC", function() require("dap").run_to_cursor() end, "Run to Cursor")
map("n", "<leader>di", function() require("dap").step_into() end, "Step Into")
map("n", "<leader>do", function() require("dap").step_over() end, "Step Over")
map("n", "<leader>dO", function() require("dap").step_out() end, "Step Out")
map("n", "<leader>dr", function() require("dap").repl.toggle() end, "Toggle REPL")
map("n", "<leader>dl", function() require("dap").run_last() end, "Run Last")
map("n", "<leader>du", function() if package.loaded.dapui then require("dapui").toggle() end end, "Toggle DAP UI")
map("n", "<leader>dt", function() require("dap").terminate() end, "Terminate")
map("n", "<leader>xl", command("lopen"), "Location List")
map("n", "<leader>xq", command("copen"), "Quickfix List")
map("n", "<leader>?", function() require("which-key").show({ global = false }) end, "Buffer Keymaps (which-key)")
map("n", "<C-w><space>", function() require("which-key").show({ keys = "<C-w>", loop = true }) end, "Window Hydra Mode (which-key)")
map("n", "<leader>-", "<C-W>s", "Split Window Below")
map("n", "<leader>|", "<C-W>v", "Split Window Right")
map("n", "<leader>ww", "<C-W>p", "Other Window")
map("n", "<leader>wx", "<C-W>x", "Swap Window")
map("n", "<leader>w-", "<C-W>s", "Split Window Below")
map("n", "<leader>w|", "<C-W>v", "Split Window Right")
map("n", "<leader>wh", "<C-W>h", "Go to Left Window")
map("n", "<leader>wj", "<C-W>j", "Go to Lower Window")
map("n", "<leader>wk", "<C-W>k", "Go to Upper Window")
map("n", "<leader>wl", "<C-W>l", "Go to Right Window")
map("n", "<leader>wd", "<C-W>c", "Delete Window")
map("n", "<leader>wm", toggle_zoom, "Toggle Zoom Mode")
map("n", "<leader>uZ", toggle_zoom, "Toggle Zoom Mode")
map("n", "zR", function() require("ufo").openAllFolds() end, "Open All Folds")
map("n", "zM", function() require("ufo").closeAllFolds() end, "Close All Folds")
map("n", "zr", function() require("ufo").openFoldsExceptKinds() end, "Open Folds Except Kinds")
map("n", "zm", function() require("ufo").closeFoldsWith() end, "Close Folds With")
map("n", "zp", function()
  local winid = require("ufo").peekFoldedLinesUnderCursor()
  if not winid then
    vim.lsp.buf.hover()
  end
end, "Peek Fold")

map("n", "<leader>ur", function()
  vim.cmd("nohlsearch")
  vim.cmd("diffupdate")
  vim.cmd("normal! <C-L>")
end, "Redraw / Clear hlsearch / Diff Update")
map("n", "<leader>us", function() toggle_bool("spell", true, false) end, "Toggle Spelling")
map("n", "<leader>uw", function() toggle_bool("wrap", true, false) end, "Toggle Wrap")
map("n", "<leader>uL", function() toggle_bool("relativenumber", true, false) end, "Toggle Relative Number")
map("n", "<leader>ud", function()
  if vim.diagnostic.is_enabled() then
    vim.diagnostic.enable(false)
  else
    vim.diagnostic.enable(true)
  end
end, "Toggle Diagnostics")
map("n", "<leader>ul", function() toggle_bool("number", true, false) end, "Toggle Line Numbers")
map("n", "<leader>uc", function()
  if vim.wo.conceallevel > 0 then
    vim.wo.conceallevel = 0
  else
    vim.wo.conceallevel = 3
  end
end, "Toggle Conceal Level")
map("n", "<leader>uA", function()
  vim.o.showtabline = (vim.o.showtabline == 0) and 2 or 0
end, "Toggle Tabline")
map("n", "<leader>uT", function()
  local ok, ts = pcall(vim.treesitter.start)
  if ok then
    if vim.b.lazyvim_ts_disabled then
      vim.treesitter.start()
      vim.b.lazyvim_ts_disabled = false
    else
      vim.treesitter.stop()
      vim.b.lazyvim_ts_disabled = true
    end
  end
end, "Toggle Treesitter Highlight")
map("n", "<leader>ub", function()
  vim.o.background = (vim.o.background == "dark") and "light" or "dark"
end, "Toggle Dark Background")
map("n", "<leader>uf", function()
  autoformat_global = not autoformat_global
  vim.notify("Auto Format (Global): " .. (autoformat_global and "on" or "off"))
end, "Toggle Auto Format (Global)")
map("n", "<leader>uF", function()
  local buf = vim.api.nvim_get_current_buf()
  autoformat_buffer[buf] = not (autoformat_buffer[buf] ~= false)
  vim.notify("Auto Format (Buffer): " .. ((autoformat_buffer[buf] ~= false) and "on" or "off"))
end, "Toggle Auto Format (Buffer)")
map("n", "<leader>ug", function()
  vim.g.snacks_animate = not vim.g.snacks_animate
  if has("ibl") then
    local ibl = require("ibl")
    if vim.g.lazyvim_indent_disabled then
      ibl.setup_buffer(0, { enabled = true })
      vim.g.lazyvim_indent_disabled = false
    else
      ibl.setup_buffer(0, { enabled = false })
      vim.g.lazyvim_indent_disabled = true
    end
  end
end, "Toggle Indent Guides")
map("n", "<leader>uh", function()
  if vim.lsp.inlay_hint then
    local enabled = vim.lsp.inlay_hint.is_enabled({ bufnr = 0 })
    vim.lsp.inlay_hint.enable(not enabled, { bufnr = 0 })
  end
end, "Toggle Inlay Hints")
map("n", "<leader>uG", function() require("gitsigns").toggle_signs() end, "Toggle Git Signs")
map("n", "<leader>un", function() Snacks.notifier.hide() end, "Dismiss All Notifications")
map("n", "<leader>uz", function() Snacks.zen() end, "Toggle Zen Mode")
map("n", "<leader>uD", function() Snacks.dim() end, "Toggle Dim")
map("n", "<leader>ut", function() require("mini.trailspace").trim() end, "Trim Trailing Whitespace")
map("n", "<leader>fr", function() Snacks.rename.rename_file() end, "Rename File")
map("c", "<S-Enter>", function() require("noice").redirect(vim.fn.getcmdline()) end, "Redirect Cmdline")
map("n", "<leader>snl", function() require("noice").cmd("last") end, "Noice Last Message")
map("n", "<leader>snh", function() require("noice").cmd("history") end, "Noice History")
map("n", "<leader>sna", function() require("noice").cmd("all") end, "Noice All")
map("n", "<leader>snd", function() require("noice").cmd("dismiss") end, "Dismiss All")
map("n", "<C-f>", function()
  if not require("noice.lsp").scroll(4) then return "<C-f>" end
end, "Scroll Forward", { expr = true, silent = true })
map("n", "<C-b>", function()
  if not require("noice.lsp").scroll(-4) then return "<C-b>" end
end, "Scroll Backward", { expr = true, silent = true })

map("n", "<leader>n", function()
  if Snacks.config.picker and Snacks.config.picker.enabled and Snacks.picker.notifications then
    Snacks.picker.notifications()
  else
    Snacks.notifier.show_history()
  end
end, "Notification History")

map("n", "gco", function()
  local row = vim.api.nvim_win_get_cursor(0)[1]
  vim.api.nvim_buf_set_lines(0, row, row, false, { "" })
  vim.api.nvim_win_set_cursor(0, { row + 1, 0 })
  require("mini.comment").toggle_lines(row + 1, row + 1)
  vim.schedule(function() vim.cmd("startinsert!") end)
end, "Add Comment Below")
map("n", "gcO", function()
  local row = vim.api.nvim_win_get_cursor(0)[1] - 1
  vim.api.nvim_buf_set_lines(0, row, row, false, { "" })
  vim.api.nvim_win_set_cursor(0, { row + 1, 0 })
  require("mini.comment").toggle_lines(row + 1, row + 1)
  vim.schedule(function() vim.cmd("startinsert!") end)
end, "Add Comment Above")


-- SECTION: extraPluginConfigs























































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


-- SECTION: lsp-servers
-- Individual LSP configurations managed by nvf.
vim.lsp.config["*"] = {["capabilities"] = capabilities,
["enable"] = true}

vim.lsp.config["basedpyright"] = {["cmd"] = {"basedpyright-langserver",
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

vim.lsp.config["clangd"] = {["capabilities"] = {["offsetEncoding"] = {"utf-8",
"utf-16"},
["textDocument"] = {["completion"] = {["editsNearCursor"] = true}}},
["cmd"] = {"clangd"},
["enable"] = true,
["filetypes"] = {"c",
"cpp",
"objc",
"objcpp",
"cuda",
"proto"},
["on_attach"] = function(client, bufnr)
  local function switch_source_header(bufnr)
    local method_name = "textDocument/switchSourceHeader"
    local client = vim.lsp.get_clients({ bufnr = bufnr, name = "clangd", })[1]
    if not client then
      return vim.notify(('method %s is not supported by any servers active on the current buffer'):format(method_name))
    end
    local params = vim.lsp.util.make_text_document_params(bufnr)
    client.request(method_name, params, function(err, result)
      if err then
        error(tostring(err))
      end
      if not result then
        vim.notify('corresponding file cannot be determined')
        return
      end
      vim.cmd.edit(vim.uri_to_fname(result))
    end, bufnr)
  end

  local function symbol_info()
    local bufnr = vim.api.nvim_get_current_buf()
    local clangd_client = vim.lsp.get_clients({ bufnr = bufnr, name = "clangd" })[1]
    if not clangd_client or not clangd_client:supports_method 'textDocument/symbolInfo' then
      return vim.notify('Clangd client not found', vim.log.levels.ERROR)
    end
    local win = vim.api.nvim_get_current_win()
    local params = vim.lsp.util.make_position_params(win, clangd_client.offset_encoding)
    clangd_client:request('textDocument/symbolInfo', params, function(err, res)
      if err or #res == 0 then
        -- Clangd always returns an error, there is not reason to parse it
        return
      end
      local container = string.format('container: %s', res[1].containerName) ---@type string
      local name = string.format('name: %s', res[1].name) ---@type string
      vim.lsp.util.open_floating_preview({ name, container }, "", {
        height = 2,
        width = math.max(string.len(name), string.len(container)),
        focusable = false,
        focus = false,
        border = 'single',
        title = 'Symbol Info',
      })
    end, bufnr)
  end

  vim.api.nvim_buf_create_user_command(
    bufnr,
    "ClangdSwitchSourceHeader",
    function(arg)
      switch_source_header(0)
    end,
    {desc = "Switch between source/header"}
  )

  vim.api.nvim_buf_create_user_command(
    bufnr,
    "ClangdShowSymbolInfo",
    function(arg)
      symbol_info()
    end,
    {desc = "Show symbol info"}
  )
end
,
["root_markers"] = {".git",
".clangd",
".clang-tidy",
".clang-format",
"compile_commands.json",
"compile_flags.txt",
"configure.ac"}}

vim.lsp.config["gleam"] = {["cmd"] = {"gleam",
"lsp"},
["enable"] = true,
["filetypes"] = {"gleam"},
["root_markers"] = {".git",
"gleam.toml"}}

vim.lsp.config["gopls"] = {["cmd"] = {"gopls"},
["enable"] = true,
["filetypes"] = {"go",
"gomod",
"gosum",
"gowork",
"gotmpl"},
["root_dir"] = function(bufnr, on_dir)
  local fname = vim.api.nvim_buf_get_name(bufnr)

  local function get_root(fname)
    if _G.nvf_gopls_mod_cache and fname:sub(1, #_G.nvf_gopls_mod_cache) == _G.nvf_gopls_mod_cache then
      local clients = vim.lsp.get_clients { name = 'gopls' }
      if #clients > 0 then
        return clients[#clients].config.root_dir
      end
    end
    return vim.fs.root(fname, 'go.work') or vim.fs.root(fname, 'go.mod') or vim.fs.root(fname, '.git')
  end

  -- see: https://github.com/neovim/nvim-lspconfig/issues/804
  if _G.nvf_gopls_mod_cache then
    on_dir(get_root(fname))
    return
  end
  local cmd = { 'go', 'env', 'GOMODCACHE' }
  local ok, err = pcall(vim.system, cmd, { text = true }, function(output)
    if output.code == 0 then
      if output.stdout then
        _G.nvf_gopls_mod_cache = vim.trim(output.stdout)
      end
      on_dir(get_root(fname))
    else
      vim.schedule(function()
        vim.notify(('[gopls] cmd failed with code %d: %s\n%s'):format(output.code, cmd, output.stderr))
      end)
    end
  end)
  if not ok then vim.notify(('[gopls] cmd failed: %s\n%s'):format(cmd, err)) end
end
}

vim.lsp.config["nixd"] = {["cmd"] = {"nixd"},
["enable"] = true,
["filetypes"] = {"nix"},
["root_markers"] = {"flake.nix",
".git"}}

vim.lsp.config["typescript-language-server"] = {["cmd"] = {"typescript-language-server",
"--stdio"},
["enable"] = true,
["filetypes"] = {"typescriptreact",
"javascriptreact",
"typescript",
"javascript"},
["handlers"] = {["_typescript.rename"] = function(_, result, ctx)
  local client = assert(vim.lsp.get_client_by_id(ctx.client_id))
  vim.lsp.util.show_document({
    uri = result.textDocument.uri,
    range = {
      start = result.position,
      ['end'] = result.position,
    },
  }, client.offset_encoding)
  vim.lsp.buf.rename()
  return vim.NIL
end
},
["init_options"] = {["hostInfo"] = "neovim"},
["on_attach"] = function(client, bufnr)
  -- ts_ls provides `source.*` code actions that apply to the whole file. These only appear in
  -- `vim.lsp.buf.code_action()` if specified in `context.only`.
  vim.api.nvim_buf_create_user_command(0, 'LspTypescriptSourceAction', function()
    local source_actions = vim.tbl_filter(function(action)
      return vim.startswith(action, 'source.')
    end, client.server_capabilities.codeActionProvider.codeActionKinds)

    vim.lsp.buf.code_action({
      context = {
        only = source_actions,
      },
    })
  end, {})
end
,
["root_markers"] = {".git",
"tsconfig.json",
"package.json"}}



-- Enable configured LSPs explicitly
vim.lsp.enable({"basedpyright",
"clangd",
"gleam",
"gopls",
"nixd",
"typescript-language-server"})


-- SECTION: lualine-custom
require("lualine").setup({
  options = {
    theme = vim.json.decode([==[{"command":{"a":{"bg":"#000000","fg":"#ffffff","gui":"bold"},"b":{"bg":"#000000","fg":"#a6adc8"},"c":{"bg":"#000000","fg":"#ffffff"}},"inactive":{"a":{"bg":"#000000","fg":"#999999","gui":"bold"},"b":{"bg":"#000000","fg":"#a6adc8"},"c":{"bg":"#000000","fg":"#ffffff"}},"insert":{"a":{"bg":"#000000","fg":"#ffffff","gui":"bold"},"b":{"bg":"#000000","fg":"#a6adc8"},"c":{"bg":"#000000","fg":"#ffffff"}},"normal":{"a":{"bg":"#000000","fg":"#ffffff","gui":"bold"},"b":{"bg":"#000000","fg":"#a6adc8"},"c":{"bg":"#000000","fg":"#ffffff"}},"replace":{"a":{"bg":"#000000","fg":"#ffffff","gui":"bold"},"b":{"bg":"#000000","fg":"#a6adc8"},"c":{"bg":"#000000","fg":"#ffffff"}},"terminal":{"a":{"bg":"#000000","fg":"#ffffff","gui":"bold"},"b":{"bg":"#000000","fg":"#a6adc8"},"c":{"bg":"#000000","fg":"#ffffff"}},"visual":{"a":{"bg":"#000000","fg":"#ffffff","gui":"bold"},"b":{"bg":"#000000","fg":"#a6adc8"},"c":{"bg":"#000000","fg":"#ffffff"}}}]==]),
    component_separators = { left = "|", right = "|" },
    section_separators = { left = "", right = "" },
    globalstatus = true,
    disabled_filetypes = {
      statusline = { "dashboard", "alpha", "snacks_dashboard", "minifiles" },
    },
  },
  sections = {
    lualine_a = { "mode" },
    lualine_b = { "branch", "diff" },
    lualine_c = {
      { "diagnostics", symbols = { error = " ", warn = " ", info = " ", hint = " " } },
      { "filetype", icon_only = true, separator = "", padding = { left = 1, right = 0 } },
      { "filename", path = 1 },
    },
    lualine_x = { "encoding", "fileformat" },
    lualine_y = { "progress" },
    lualine_z = { "location" },
  },
})


-- SECTION: mappings
vim.keymap.set("n", "<leader>dc", require('dap').continue, {["desc"] = "Continue",
["expr"] = false,
["noremap"] = true,
["nowait"] = false,
["remap"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false})
vim.keymap.set("n", "<leader>dR", require('dap').restart, {["desc"] = "Restart",
["expr"] = false,
["noremap"] = true,
["nowait"] = false,
["remap"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false})
vim.keymap.set("n", "<leader>dq", require('dap').terminate, {["desc"] = "Terminate",
["expr"] = false,
["noremap"] = true,
["nowait"] = false,
["remap"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false})
vim.keymap.set("n", "<leader>d.", require('dap').run_last, {["desc"] = "Re-run Last Debug Session",
["expr"] = false,
["noremap"] = true,
["nowait"] = false,
["remap"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false})
vim.keymap.set("n", "<leader>dr", require('dap').repl.toggle, {["desc"] = "Toggle Repl",
["expr"] = false,
["noremap"] = true,
["nowait"] = false,
["remap"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false})
vim.keymap.set("n", "<leader>dh", require('dap.ui.widgets').hover, {["desc"] = "Hover",
["expr"] = false,
["noremap"] = true,
["nowait"] = false,
["remap"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false})
vim.keymap.set("n", "<leader>db", require('dap').toggle_breakpoint, {["desc"] = "Toggle breakpoint",
["expr"] = false,
["noremap"] = true,
["nowait"] = false,
["remap"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false})
vim.keymap.set("n", "<leader>dgc", require('dap').run_to_cursor, {["desc"] = "Continue to the current cursor",
["expr"] = false,
["noremap"] = true,
["nowait"] = false,
["remap"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false})
vim.keymap.set("n", "<leader>dgi", require('dap').step_into, {["desc"] = "Step into function",
["expr"] = false,
["noremap"] = true,
["nowait"] = false,
["remap"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false})
vim.keymap.set("n", "<leader>dgo", require('dap').step_out, {["desc"] = "Step out of function",
["expr"] = false,
["noremap"] = true,
["nowait"] = false,
["remap"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false})
vim.keymap.set("n", "<leader>dgj", require('dap').step_over, {["desc"] = "Next step",
["expr"] = false,
["noremap"] = true,
["nowait"] = false,
["remap"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false})
vim.keymap.set("n", "<leader>dgk", require('dap').step_back, {["desc"] = "Step back",
["expr"] = false,
["noremap"] = true,
["nowait"] = false,
["remap"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false})
vim.keymap.set("n", "<leader>dvo", require('dap').up, {["desc"] = "Go up stacktrace",
["expr"] = false,
["noremap"] = true,
["nowait"] = false,
["remap"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false})
vim.keymap.set("n", "<leader>dvi", require('dap').down, {["desc"] = "Go down stacktrace",
["expr"] = false,
["noremap"] = true,
["nowait"] = false,
["remap"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false})
vim.keymap.set({"n"}, "<leader>bc", ":BufferLinePick<CR>", {["desc"] = "Pick buffer",
["expr"] = false,
["noremap"] = true,
["nowait"] = false,
["remap"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false})
vim.keymap.set({"n"}, "<leader>bmn", ":BufferLineMoveNext<CR>", {["desc"] = "Move next buffer",
["expr"] = false,
["noremap"] = true,
["nowait"] = false,
["remap"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false})
vim.keymap.set({"n"}, "<leader>bmp", ":BufferLineMovePrev<CR>", {["desc"] = "Move previous buffer",
["expr"] = false,
["noremap"] = true,
["nowait"] = false,
["remap"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false})
vim.keymap.set({"n"}, "<leader>bn", ":BufferLineCycleNext<CR>", {["desc"] = "Next buffer",
["expr"] = false,
["noremap"] = true,
["nowait"] = false,
["remap"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false})
vim.keymap.set({"n"}, "<leader>bp", ":BufferLineCyclePrev<CR>", {["desc"] = "Previous buffer",
["expr"] = false,
["noremap"] = true,
["nowait"] = false,
["remap"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false})
vim.keymap.set({"n"}, "<leader>bsd", ":BufferLineSortByDirectory<CR>", {["desc"] = "Sort buffers by directory",
["expr"] = false,
["noremap"] = true,
["nowait"] = false,
["remap"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false})
vim.keymap.set({"n"}, "<leader>bse", ":BufferLineSortByExtension<CR>", {["desc"] = "Sort buffers by extension",
["expr"] = false,
["noremap"] = true,
["nowait"] = false,
["remap"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false})
vim.keymap.set({"n"}, "<leader>bsi", function() require("bufferline").sort_buffers_by(function (buf_a, buf_b) return buf_a.id < buf_b.id end) end, {["desc"] = "Sort buffers by ID",
["expr"] = false,
["noremap"] = true,
["nowait"] = false,
["remap"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false})
vim.keymap.set({"n"}, "<leader>c0", "<Plug>(git-conflict-none)", {["desc"] = "Choose None [Git-Conflict]",
["expr"] = false,
["noremap"] = true,
["nowait"] = false,
["remap"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false})
vim.keymap.set({"n"}, "<leader>cb", "<Plug>(git-conflict-both)", {["desc"] = "Choose Both [Git-Conflict]",
["expr"] = false,
["noremap"] = true,
["nowait"] = false,
["remap"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false})
vim.keymap.set({"n"}, "<leader>co", "<Plug>(git-conflict-ours)", {["desc"] = "Choose Ours [Git-Conflict]",
["expr"] = false,
["noremap"] = true,
["nowait"] = false,
["remap"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false})
vim.keymap.set({"n"}, "<leader>ct", "<Plug>(git-conflict-theirs)", {["desc"] = "Choose Theirs [Git-Conflict]",
["expr"] = false,
["noremap"] = true,
["nowait"] = false,
["remap"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false})
vim.keymap.set({"n"}, "<leader>hD", function() package.loaded.gitsigns.diffthis('~') end, {["desc"] = "Diff project [Gitsigns]",
["expr"] = false,
["noremap"] = true,
["nowait"] = false,
["remap"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false})
vim.keymap.set({"n"}, "<leader>hP", package.loaded.gitsigns.preview_hunk, {["desc"] = "Preview hunk [Gitsigns]",
["expr"] = false,
["noremap"] = true,
["nowait"] = false,
["remap"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false})
vim.keymap.set({"n"}, "<leader>hR", package.loaded.gitsigns.reset_buffer, {["desc"] = "Reset buffer [Gitsigns]",
["expr"] = false,
["noremap"] = true,
["nowait"] = false,
["remap"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false})
vim.keymap.set({"n"}, "<leader>hS", package.loaded.gitsigns.stage_buffer, {["desc"] = "Stage buffer [Gitsigns]",
["expr"] = false,
["noremap"] = true,
["nowait"] = false,
["remap"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false})
vim.keymap.set({"n"}, "<leader>hb", function() package.loaded.gitsigns.blame_line{full=true} end, {["desc"] = "Blame line [Gitsigns]",
["expr"] = false,
["noremap"] = true,
["nowait"] = false,
["remap"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false})
vim.keymap.set({"n"}, "<leader>hd", package.loaded.gitsigns.diffthis, {["desc"] = "Diff this [Gitsigns]",
["expr"] = false,
["noremap"] = true,
["nowait"] = false,
["remap"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false})
vim.keymap.set({"n"}, "<leader>hr", package.loaded.gitsigns.reset_hunk, {["desc"] = "Reset hunk [Gitsigns]",
["expr"] = false,
["noremap"] = true,
["nowait"] = false,
["remap"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false})
vim.keymap.set({"n"}, "<leader>hs", package.loaded.gitsigns.stage_hunk, {["desc"] = "Stage hunk [Gitsigns]",
["expr"] = false,
["noremap"] = true,
["nowait"] = false,
["remap"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false})
vim.keymap.set({"n"}, "<leader>hu", package.loaded.gitsigns.undo_stage_hunk, {["desc"] = "Undo stage hunk [Gitsigns]",
["expr"] = false,
["noremap"] = true,
["nowait"] = false,
["remap"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false})
vim.keymap.set({"n"}, "<leader>tb", package.loaded.gitsigns.toggle_current_line_blame, {["desc"] = "Toggle blame [Gitsigns]",
["expr"] = false,
["noremap"] = true,
["nowait"] = false,
["remap"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false})
vim.keymap.set({"n"}, "<leader>td", package.loaded.gitsigns.toggle_deleted, {["desc"] = "Toggle deleted [Gitsigns]",
["expr"] = false,
["noremap"] = true,
["nowait"] = false,
["remap"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false})
vim.keymap.set({"n"}, "[c", function()
  if vim.wo.diff then return "[c" end

  vim.schedule(function() package.loaded.gitsigns.prev_hunk() end)

  return '<Ignore>'
end
, {["desc"] = "Previous hunk [Gitsigns]",
["expr"] = true,
["noremap"] = true,
["nowait"] = false,
["remap"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false})
vim.keymap.set({"n"}, "[x", "<Plug>(git-conflict-next-conflict)", {["desc"] = "Go to the next Conflict [Git-Conflict]",
["expr"] = false,
["noremap"] = true,
["nowait"] = false,
["remap"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false})
vim.keymap.set({"n"}, "]c", function()
  if vim.wo.diff then return "]c" end

  vim.schedule(function() package.loaded.gitsigns.next_hunk() end)

  return '<Ignore>'
end
, {["desc"] = "Next hunk [Gitsigns]",
["expr"] = true,
["noremap"] = true,
["nowait"] = false,
["remap"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false})
vim.keymap.set({"n"}, "]x", "<Plug>(git-conflict-prev-conflict)", {["desc"] = "Go to the previous Conflict [Git-Conflict]",
["expr"] = false,
["noremap"] = true,
["nowait"] = false,
["remap"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false})
vim.keymap.set({"v"}, "<leader>hr", function() package.loaded.gitsigns.reset_hunk {vim.fn.line('.'), vim.fn.line('v')} end, {["desc"] = "Reset hunk [Gitsigns]",
["expr"] = false,
["noremap"] = true,
["nowait"] = false,
["remap"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false})
vim.keymap.set({"v"}, "<leader>hs", function() package.loaded.gitsigns.stage_hunk {vim.fn.line('.'), vim.fn.line('v')} end, {["desc"] = "Stage hunk [Gitsigns]",
["expr"] = false,
["noremap"] = true,
["nowait"] = false,
["remap"] = false,
["script"] = false,
["silent"] = true,
["unique"] = false})


-- SECTION: mojo
require("mojo").setup({
  lsp = { enabled = false },
  treesitter = { enabled = false },
  format = { enabled = false },
  completion = { enabled = false },
  debug = { enabled = false },
  terminal = { enabled = false },
  statusline = { enabled = false },
})
require("conform").setup({
  formatters = {
    mojo = {
      command = "devbox",
      args = { "run", "--", "pixi", "run", "mojo", "format", "$FILENAME" },
      stdin = false,
    },
  },
  formatters_by_ft = { mojo = { "mojo" } },
})


vim.lsp.config("mojo", {
  cmd = { "devbox", "run", "--", "pixi", "run", "mojo-lsp-server" },
  filetypes = { "mojo" },
  root_markers = { "devbox.json", "pixi.toml", "mojoproject.toml", ".git" },
})
vim.lsp.enable("mojo")


-- SECTION: rustaceanvim
local blink_ok, blink = pcall(require, "blink.cmp")
local ra_caps = blink_ok and blink.get_lsp_capabilities() or vim.lsp.protocol.make_client_capabilities()

vim.g.rustaceanvim = {
  server = {
    capabilities = ra_caps,
    settings = {
      ["rust-analyzer"] = {
        cargo = {
          allFeatures = true,
          buildScripts = { enable = true },
        },
        check = {
          enable = true,
          command = "clippy",
          extraArgs = { "--no-deps" },
        },
        procMacro = { enable = true },
        inlayHints = {
          bindingModeHints = { enable = false },
          closureReturnTypeHints = { enable = "never" },
          lifetimeElisionHints = { enable = "never" },
          parameterHints = { enable = true },
          typeHints = { enable = true },
          maxLength = 25,
        },
      },
    },
    on_attach = function(_, bufnr)
      local map = function(lhs, rhs, desc)
        vim.keymap.set("n", lhs, rhs, { buffer = bufnr, desc = desc })
      end
      map("K", function() vim.cmd("RustLsp hover actions") end, "Rust Hover Actions")
      map("<leader>cR", function() vim.cmd("RustLsp runnables") end, "Rust Runnables")
      map("<leader>cD", function() vim.cmd("RustLsp debuggables") end, "Rust Debuggables")
      map("<leader>cE", function() vim.cmd("RustLsp expandMacro") end, "Expand Macro")
      map("<leader>cO", function() vim.cmd("RustLsp openDocs") end, "Open Docs.rs")
      map("<leader>ce", function() vim.cmd("RustLsp explainError") end, "Explain Error")
      map("<leader>cg", function() vim.cmd("RustLsp crateGraph") end, "Crate Graph")
    end,
  },
  tools = {
    hover_actions = { auto_focus = true },
    float_win_config = { border = "rounded" },
  },
  dap = {
    adapter = {
      type = "executable",
      command = "lldb-dap",
      name = "lldb",
    },
  },
}


-- SECTION: treesitter-textobjects
vim.api.nvim_create_autocmd("VimEnter", {
  once = true,
  callback = function()
    local ok, configs = pcall(require, "nvim-treesitter.configs")
    if not ok then return end
    configs.setup({
      textobjects = {
        select = {
          enable = true,
          lookahead = true,
          keymaps = {
            ["ac"] = { query = "@class.outer", desc = "around class" },
            ["ic"] = { query = "@class.inner", desc = "inside class" },
            ["af"] = { query = "@function.outer", desc = "around function" },
            ["if"] = { query = "@function.inner", desc = "inside function" },
          },
        },
        move = {
          enable = true,
          set_jumps = true,
          goto_next_start = {
            ["]f"] = { query = "@function.outer", desc = "Next function" },
            ["]c"] = { query = "@class.outer", desc = "Next class" },
          },
          goto_next_end = {
            ["]F"] = { query = "@function.outer", desc = "Next function end" },
            ["]C"] = { query = "@class.outer", desc = "Next class end" },
          },
          goto_previous_start = {
            ["[f"] = { query = "@function.outer", desc = "Prev function" },
            ["[c"] = { query = "@class.outer", desc = "Prev class" },
          },
          goto_previous_end = {
            ["[F"] = { query = "@function.outer", desc = "Prev function end" },
            ["[C"] = { query = "@class.outer", desc = "Prev class end" },
          },
        },
        swap = {
          enable = true,
          swap_next = {
            ["<leader>cp"] = { query = "@parameter.inner", desc = "Swap next parameter" },
          },
          swap_previous = {
            ["<leader>cP"] = { query = "@parameter.inner", desc = "Swap prev parameter" },
          },
        },
      },
    })
  end,
})



