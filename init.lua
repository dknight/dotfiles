--------------------------------------------------------------------------
-- Locals
--------------------------------------------------------------------------
local homedir = vim.fn.expand("$HOME")
local feedkey = function(k)
	vim.api.nvim_feedkeys(
		vim.api.nvim_replace_termcodes(k, true, false, true),
		"n",
		false
	)
end

--------------------------------------------------------------------------
-- Vim options
--------------------------------------------------------------------------
vim.g.mapleader = ","
vim.g.maplocalleader = "\\"
vim.opt.exrc = false
vim.opt.secure = true
vim.opt.number = true
vim.opt.mouse = ""
vim.opt.spelllang = "en_us"
vim.opt.foldmethod = "indent"
vim.opt.foldlevel = 99
vim.opt.clipboard = "unnamedplus"
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.expandtab = false
vim.opt.smartindent = true
vim.opt.list = true
vim.opt.ignorecase = true
vim.opt.infercase = true
vim.opt.smartcase = true
vim.opt.listchars = { tab = "⏵ ", trail = "." } -- , eol = "$"
vim.opt.rulerformat = "%l,%v"
vim.opt.colorcolumn = "75,79"
vim.opt.undofile = true
vim.opt.undodir = homedir .. "/.undodir"
vim.opt.lazyredraw = false
vim.opt.textwidth = 78
vim.opt.endoffile = true
vim.opt.completeopt = { "menu", "menuone", "noselect" }
vim.opt.shortmess:append("c")
vim.opt.termguicolors = false

--------------------------------------------------------------------------
-- Auto commands
--------------------------------------------------------------------------
vim.api.nvim_create_autocmd({ "FileType" }, {
	pattern = { "sh" },
	callback = function(_)
		vim.keymap.set("n", "<f5>", "<cmd>w<cr><cmd>!%%%<cr>")
	end,
})
vim.api.nvim_create_autocmd({ "FileType" }, {
	pattern = { "html", "xml", "css", "md" },
	callback = function(_)
		vim.opt.shiftwidth = 2
		vim.opt.softtabstop = 2
		vim.opt.expandtab = true
		-- vim.cmd("EmmetInstall")
	end,
})
vim.api.nvim_create_autocmd("FileType", {
	pattern = "c",
	callback = function()
		vim.opt_local.tabstop = 8
		vim.opt_local.shiftwidth = 8
		vim.opt_local.softtabstop = 8
		vim.opt_local.expandtab = false

		vim.opt_local.cindent = true
		vim.opt_local.smartindent = false

		vim.opt_local.textwidth = 80
		vim.opt_local.colorcolumn = "80"

		local build_cmd = "<cmd>w<cr><cmd>!gcc % -o %< && ./%<<cr>"
		if vim.uv.fs_stat("Makefile") ~= nil then
			build_cmd = "<cmd>wa<cr><cmd>!make<cr>"
		end

		vim.keymap.set("n", "<f5>", build_cmd, {
			buffer = true,
			silent = true,
		})
	end,
})

--------------------------------------------------------------------------
-- Common abbreviations
--------------------------------------------------------------------------
vim.cmd("iab <expr> date! system('date +%Y-%m-%d')")
vim.cmd("iab <expr> datetime! system('date --rfc-3339=seconds')")

--------------------------------------------------------------------------
-- Colors
--------------------------------------------------------------------------
vim.cmd.colorscheme("sorbet")
vim.cmd([[
	highlight NonText ctermbg=None ctermfg=238
]])
vim.api.nvim_set_hl(
	0,
	"MatchParen",
	{ bg = "none", bold = true })

--------------------------------------------------------------------------
-- Key mappings
--------------------------------------------------------------------------
vim.keymap.set("i", "jk", "<Esc>")
vim.keymap.set({ "i", "n", "v" }, "<up>", "<nop>")
vim.keymap.set({ "i", "n", "v" }, "<down>", "<nop>")
vim.keymap.set({ "i", "n", "v" }, "<left>", "<nop>")
vim.keymap.set({ "i", "n", "v" }, "<right>", "<nop>")
vim.keymap.set("n", "<leader>b", "<cmd>bd!<cr>")
vim.keymap.set("n", "[b", "<cmd>bprev<cr>", { silent = true })
vim.keymap.set("n", "]b", "<cmd>bnext<cr>", { silent = true })
vim.keymap.set("n", "[B", "<cmd>bfirst<cr>", { silent = true })
vim.keymap.set("n", "]B", "<cmd>blast<cr>", { silent = true })
vim.keymap.set("n", "[c", "<cmd>cprev<cr>", { silent = true })
vim.keymap.set("n", "]c", "<cmd>cnext<cr>", { silent = true })
vim.keymap.set("n", "[C", "<cmd>cfirst<cr>", { silent = true })
vim.keymap.set("n", "]C", "<cmd>clast<cr>", { silent = true })
vim.keymap.set("n", "[t", "<cmd>tabnext<cr>", { silent = true })
vim.keymap.set("n", "]t", "<cmd>tabprev<cr>", { silent = true })
vim.keymap.set("n", "[T", "<cmd>tabfirst<cr>", { silent = true })
vim.keymap.set("n", "]T", "<cmd>tablast<cr>", { silent = true })
vim.keymap.set("n", "<leader>T", "<cmd>tabnew<cr>", { silent = true })
vim.keymap.set("n", "<leader>j", "<cmd>m.+1<cr>")
vim.keymap.set("n", "<leader>k", "<cmd>m.-2<cr>")
vim.keymap.set({ "n", "i" }, "<leader>;", "A;<Esc>")
vim.keymap.set({ "n", "i" }, "<leader>,", "A,<Esc>")
vim.keymap.set({ "n", "x" }, "&", "<cmd>&&<Esc>")
vim.keymap.set("n", "<c-l>", "<cmd>set hlsearch!<cr>")
vim.keymap.set("c", "%%", '<c-r>=fnameescape(expand("%:h"))."/"<cr>')
vim.keymap.set("n", "<leader>s", ":setlocal spell!<cr>")

vim.keymap.set("n", "<leader>dk", "<cmd>lua vim.diagnostic.goto_next()<cr>")
vim.keymap.set("n", "<leader>dj", "<cmd>lua vim.diagnostic.goto_prev()<cr>")
vim.keymap.set("n", "<leader>dl", "<cmd>Telescope diagnostics<cr>")
vim.keymap.set("n", "<leader>r", "<cmd>lua vim.lsp.buf.rename()<cr>")
vim.keymap.set("n", "<leader>A", "<cmd>lua vim.lsp.buf.code.action()<cr>")

--------------------------------------------------------------------------
-- Install Lazy.nvim
--------------------------------------------------------------------------
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	local out = vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"--branch=stable",
		lazyrepo,
		lazypath,
	})
	if vim.v.shell_error ~= 0 then
		vim.api.nvim_echo({
			{ "Failed to clone lazy.nvim:\n", "ErrorMsg" },
			{ out,                            "WarningMsg" },
			{ "\nPress any key to exit..." },
		}, true, {})
		vim.fn.getchar()
		os.exit(1)
	end
end
vim.opt.rtp:prepend(lazypath)

--------------------------------------------------------------------------
-- Plugins
--------------------------------------------------------------------------
local plugins = {
	-- {
	-- 	"github/copilot.vim",
	-- 	config = function()
	-- 		vim.g.copilot_filetypes = {
	-- 			lua = false,
	-- 			asm_ca65 = false,
	-- 			['*'] = true,
	-- 		}
	-- 	end,
	-- },
	"L3MON4D3/LuaSnip",
	"tpope/vim-commentary",
	"tpope/vim-surround",
	"tpope/vim-repeat",
	"ctrlpvim/ctrlp.vim",
	"windwp/nvim-autopairs",
	"nelstrom/vim-visual-star-search",
	"dhruvasagar/vim-table-mode", -- use command :TableModeEnable
	{
		"nvim-treesitter/nvim-treesitter",
		branch = "main",
		build = ":TSUpdate", --:TSInstall c lua vim vimdoc markdown
	},
	"nvim-telescope/telescope.nvim",
	-- {
	-- 	"S1M0N38/love2d.nvim",
	-- 	cmd = "LoveRun",
	-- 	opts = {},
	-- 	keys = {
	-- 		{
	-- 			"<leader>v",
	-- 			desc = "LÖVE",
	-- 		},
	-- 		{
	-- 			"<f6>",
	-- 			"<cmd>w<cr><cmd>LoveRun<cr>",
	-- 			desc = "Run LÖVE",
	-- 		},
	-- 		{
	-- 			"<f7>",
	-- 			"<cmd>LoveStop<cr>",
	-- 			desc = "Stop LÖVE",
	-- 		},
	-- 	},
	-- },
	-- {
	-- 	"dknight/zx.nvim",
	-- 	dependencies = {
	-- 		"L3MON4D3/LuaSnip",
	-- 	},
	-- 	name = "zx.nvim",
	-- 	opts = {
	-- 		emulator = "fbzx",
	-- 		build_key = "<F9>",
	-- 		run_key = "<F10>",
	-- 		emulator_opts = {
	-- 			hook = true,
	-- 			nosound = false,
	-- 		},
	-- 	},
	-- },
	{
		"dknight/nes.nvim",
		-- dir = "~/lab/nes.nvim",
		dependencies = {
			"L3MON4D3/LuaSnip",
		},
		name = "nes.nvim",
		opts = {
			-- emulator = "Mesen",
			emulator = "fceux",
			use_make = true,
			run_key = "<F4>",
			run_debug_key = "<F5>",
			build_key = "<F6>",
			simulate_key = "<F9>",
			clean_key = "<F10>",
		},
	},
}

--------------------------------------------------------------------------
-- Load Lazy.nvim
--------------------------------------------------------------------------
require("lazy").setup(plugins, {
	spec = {
		-- import your plugins
		{ import = "plugins" },
	},
	-- Configure any other settings here. See the documentation for
	-- more details, colorscheme that will be used when installing plugins.
	install = { colorscheme = { "retrobox" } },
	-- automatically check for plugin updates
	checker = { enabled = true },
})


--------------------------------------------------------------------------
-- Vim surround
--------------------------------------------------------------------------
vim.g.surround_indent = 1

--------------------------------------------------------------------------
-- Ctrl-P
--------------------------------------------------------------------------
vim.opt.wildignore:append({
	"*/node_modules/*",
	"*.so",
	"*.swp",
	"*.zip",
	"*.git",
	"*.o",
	"*.a",
	"*.dbg",
})

--------------------------------------------------------------------------
-- netrw
--------------------------------------------------------------------------
vim.g.netrw_banner = 1
vim.g.netrw_liststyle = 3
vim.g.netrw_browse_split = 0
vim.g.netrw_winsize = 100
vim.g.netrw_altv = 1
vim.keymap.set({ "n", "i" }, "<c-g>", "<cmd>Vex<cr>")

--------------------------------------------------------------------------
-- Load LSP
--------------------------------------------------------------------------
local lua_ls_config = {
	name = "lua_ls",
	cmd = { "lua-language-server" },
	root_dir = vim.fs.root(0,
		{ ".luarc.json", ".luarc.jsonc", "main.lua", "init.lua" }),

	settings = {
		Lua = {
			format = {
				enable = true,
				column_limit = 78,
			},
		},
	},

	on_attach = function(_, bufnr)
		-- format on save (real working solution)
		vim.api.nvim_create_autocmd("BufWritePre", {
			buffer = bufnr,
			callback = function()
				vim.lsp.buf.format()
			end,
		})
	end,
}

vim.api.nvim_create_autocmd("FileType", {
	pattern = "lua",
	callback = function()
		vim.lsp.start(lua_ls_config)
		vim.keymap.set("n", "<f5>", "<cmd>w<cr><cmd>!lua %<cr>", {
			buffer = true,
			silent = true,
		})
	end,
})

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		vim.bo[args.buf].omnifunc = "v:lua.vim.lsp.omnifunc"
	end,
})

vim.api.nvim_create_autocmd({ "TextChangedI", "TextChangedP" }, {
	callback = function()
		-- Don't trigger if menu open or no LSP
		if vim.fn.pumvisible() == 1 then return end
		if not next(vim.lsp.get_clients({ bufnr = 0 })) then return end

		local line = vim.api.nvim_get_current_line()
		local col = vim.fn.col(".")

		if col == 0 then return end

		local ch = line:sub(col - 1, col - 1)

		-- Trigger only on words / . / _
		if ch:match("[%w_.]") then
			feedkey("<C-x><C-o>")
		end
	end,
})

--------------------------------------------------------------------------
-- clang
--------------------------------------------------------------------------
local clangd_config = {
	name = "clangd",
	cmd = { "clangd" },
	root_dir = vim.fs.root(0, {
		"compile_commands.json",
		"compile_flags.txt",
		".git",
	}),

	on_attach = function(_, bufnr)
		vim.keymap.set("n", "<leader>cf", function()
			vim.lsp.buf.format()
		end, {
			buffer = bufnr,
			silent = true,
		})
	end,

	-- on_attach = function(_, bufnr)
	-- 	vim.api.nvim_create_autocmd("BufWritePre", {
	-- 		buffer = bufnr,
	-- 		callback = function()
	-- 			vim.lsp.buf.format()
	-- 		end,
	-- 	})
	-- end,
}

vim.api.nvim_create_autocmd("FileType", {
	pattern = { "c", "cpp" },
	callback = function()
		vim.lsp.start(clangd_config)
	end,
})

--------------------------------------------------------------------------
-- luasnip
--------------------------------------------------------------------------
require("luasnip.loaders.from_snipmate").lazy_load()
local luasnip = require("luasnip")

-- SMART TAB
vim.keymap.set("i", "<Tab>", function()
	if luasnip.expand_or_jumpable() then
		luasnip.expand_or_jump()
		return
	end

	if vim.fn.pumvisible() == 1 then
		feedkey("<C-n>")
		return
	end

	feedkey("<Tab>")
end, { silent = true })

vim.keymap.set("i", "<S-Tab>", function()
	if luasnip.jumpable(-1) then
		luasnip.jump(-1)
		return
	end

	if vim.fn.pumvisible() == 1 then
		feedkey("<C-p>")
		return
	end

	feedkey("<S-Tab>")
end, { silent = true })

vim.keymap.set("s", "<Tab>", function()
	if luasnip.jumpable(1) then
		luasnip.jump(1)
	end
end)

vim.keymap.set("s", "<S-Tab>", function()
	if luasnip.jumpable(-1) then
		luasnip.jump(-1)
	end
end)

vim.keymap.set({ "i", "s" }, "<C-e>", function()
	if luasnip.choice_active() then
		luasnip.change_choice(1)
	end
end)
