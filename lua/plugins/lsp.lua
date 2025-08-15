return {
	"neovim/nvim-lspconfig",
	dependencies = {
		"stevearc/conform.nvim",
		"williamboman/mason.nvim",
		"williamboman/mason-lspconfig.nvim",
		"hrsh7th/cmp-nvim-lsp",
		"hrsh7th/cmp-buffer",
		"hrsh7th/cmp-path",
		"hrsh7th/cmp-cmdline",
		"hrsh7th/nvim-cmp",
		"L3MON4D3/LuaSnip",
		"saadparwaiz1/cmp_luasnip",
		"j-hui/fidget.nvim",
	},

	config = function()
		require("conform").setup({
			formatters_by_ft = {
			}
		})
		local cmp = require('cmp')
		local cmp_lsp = require("cmp_nvim_lsp")
		local capabilities = vim.tbl_deep_extend(
			"force",
			{},
			vim.lsp.protocol.make_client_capabilities(),
			cmp_lsp.default_capabilities())


            require("fidget").setup({})
            require("mason").setup()
			require("mason-lspconfig").setup({
				ensure_installed = {
					'lua_ls',
					'intelephense',
				},
				handlers = {
					function(server_name) -- default handler (optional)
						require("lspconfig")[server_name].setup {
							capabilities = capabilities
						}
					end,

					["lua_ls"] = function()
						local lspconfig = require("lspconfig")
						lspconfig.lua_ls.setup {
							capabilities = capabilities,
							settings = {
								Lua = {
									runtime = { version = "Lua 5.1" },
									diagnostics = {
										globals = { "bit", "vim", "it", "describe", "before_each", "after_each" },
									}
								}
							}
						}
					end,

                    ["docker_compose_language_service"] = function ()
                        local lspconfig = require("lspconfig")

                        lspconfig.docker_compose_language_service.setup {
                            capabilities = capabilities,
                            settings = {
                                filetypes = { 'yaml.docker-compose' },
                            }
                        }
                    end,

                    ["dockerls"] = function ()
                        local lspconfig = require("lspconfig")

                        lspconfig.dockerls.setup {
                            capabilities = capabilities,
                            settings = {
                                docker = {
                                    languageserver = {
                                        formatter = {
                                            ignoreMultilineInstructions = true,
                                        }
                                    }
                                }
                            }
                        }
                    end,

                    ["postgres_lsp"] = function ()
                        local lspconfig = require("lspconfig")

                        lspconfig.postgres_lsp.setup {
                            capabilities = capabilities,
                        }
                    end,

				}
			})

            local lspconfig = require("lspconfig")

            lspconfig.postgres_lsp.setup {}
            lspconfig.dockerls.setup {}

			local cmp_select = { behavior = cmp.SelectBehavior.Select }

			cmp.setup({
				snippet = {
				},
				mapping = cmp.mapping.preset.insert({
					['<C-p>'] = cmp.mapping.select_prev_item(cmp_select),
					['<C-n>'] = cmp.mapping.select_next_item(cmp_select),
					['<C-y>'] = cmp.mapping.confirm({ select = true }),
					["<C-Space>"] = cmp.mapping.complete(),
				}),
				sources = cmp.config.sources({
					{ name = 'nvim_lsp' },
				}, {
					{ name = 'buffer' },
				})
			})

			vim.diagnostic.config({
				-- update_in_insert = true,
				float = {
					focusable = false,
					style = "minimal",
					border = "rounded",
					source = "always",
					header = "",
					prefix = "",
				},
			})
		end
	}
