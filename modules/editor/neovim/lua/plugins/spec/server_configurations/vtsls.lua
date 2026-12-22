return {
	config = function()
		local vuePluginPath = vim.env.VTSLS_VUE_TYEPESCRIPT_PLUGIN
		local vue_plugin = {
			name = '@vue/typescript-plugin',
			location = vuePluginPath,
			languages = { 'vue' },
			configNamespace = 'typescript',
		}

		return {
			settings = {
				vtsls = {
					tsserver = {
						globalPlugins = {
							vue_plugin,
						},
					},
				},
			},
			filetypes = { 'typescript', 'javascript', 'javascriptreact', 'typescriptreact', 'vue' },
		}
	end
}
