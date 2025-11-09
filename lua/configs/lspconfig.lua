local M = {}

local on_attach = function(_, bufnr)
	local map = function(mode, lhs, rhs, opts)
		local options = { buffer = bufnr }
		if opts then
			options = vim.tbl_deep_extend("force", options, opts)
		end
		vim.keymap.set(mode, lhs, rhs, options)
	end

	map("n", "gD", vim.lsp.buf.declaration, { desc = "LSP go to declaration" })
	map("n", "gd", vim.lsp.buf.definition, { desc = "LSP go to definition" })
	map("n", "gi", vim.lsp.buf.implementation, { desc = "LSP go to implementation" })
	map("n", "<C-k>", vim.lsp.buf.signature_help, { desc = "LSP show signature help" })
	map("n", "gr", require("fzf-lua").lsp_references, { desc = "Code References" })
	map("n", "<leader>a", function()
		require("fzf-lua").lsp_code_actions({
			winopts = {
				relative = "cursor",
				width = 0.6,
				height = 0.6,
				row = 1,
				preview = { vertical = "up:70%" },
			},
		})
	end, { desc = "Code Action" })
end

local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities.textDocument.completion.completionItem = {
	documentationFormat = { "markdown", "plaintext" },
	snippetSupport = true,
	preselectSupport = false,
	insertReplaceSupport = true,
	labelDetailsSupport = true,
	deprecatedSupport = true,
	commitCharactersSupport = true,
	tagSupport = { valueSet = { 1 } },
	resolveSupport = {
		properties = {
			"documentation",
			"detail",
			"additionalTextEdits",
		},
	},
}

M.capabilities = capabilities

M.on_init = function(client, _)
	if client.supports_method("textDocument/semanticTokens") then
		client.server_capabilities.semanticTokensProvider = nil
	end
end

M.generate_on_attach = function(custom_on_attach)
	return function(client, bufnr)
		on_attach(client, bufnr)

		if custom_on_attach then
			custom_on_attach(client, bufnr)
		end
	end
end

M.lsp = {
	vtsls = {
		inlay_hints_settings = {
			parameterNames = {
				enabled = "all",
			},
			parameterTypes = {
				enabled = true,
			},
			variableTypes = {
				enabled = true,
			},
			propertyDeclarationTypes = {
				enabled = true,
			},
			functionLikeReturnTypes = {
				enabled = true,
			},
		},
	},
}

return M
