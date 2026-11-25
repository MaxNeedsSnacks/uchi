-- vue_ls only covers the template and style blocks of .vue files, for the script block
-- vtsls needs to know about vue's typescript plugin from the vue_ls install
local vue_plugin = {
	name = "@vue/typescript-plugin",
	location = vim.fs.joinpath(vim.env.MASON, "packages/vue-language-server/node_modules/@vue/language-server"),
	languages = { "vue" },
	configNamespace = "typescript",
}

vim.lsp.config("vtsls", {
	filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact", "vue" },
	settings = {
		vtsls = {
			tsserver = { globalPlugins = { vue_plugin } },
		},
	},
})
