return {
	"mrcjkb/rustaceanvim",
	version = "^9", -- Recommended
	lazy = false, -- This plugin is already lazy
	config = function()
		vim.g.rustaceanvim = {
			server = {
				settings = {
					["rust-analyzer"] = {
						cargo = {
							allFeatures = true,
						},
						procMacro = {
							enable = true,
						},
					},
				},
			},
			tools = {
				-- Override how *any* cargo command runs (runnables, tests, etc.)
				executor = {
					execute_command = function(cmd, args, cwd, opts)
						-- Insert --release if not already present
						if not vim.tbl_contains(args, "--release") then
							-- Place before any "--" separator if it exists
							local sep_index = vim.fn.index(args, "--")
							if sep_index ~= -1 then
								table.insert(args, sep_index, "--release")
							else
								table.insert(args, 2, "--release")
							end
						end

						require("rustaceanvim.executors.termopen").execute_command(cmd, args, cwd, opts)
					end,
				},

				-- For normal tests (`cargo test`)
				test_executor = {
					execute_command = function(cmd, args, cwd, opts)
						if cmd == "cargo" then
							-- replace "test" with "nextest run" and add --release
							args[1] = "nextest"
							table.insert(args, 2, "run")
							if not vim.tbl_contains(args, "--release") then
								local sep_index = vim.fn.index(args, "--")
								if sep_index ~= -1 then
									table.insert(args, sep_index, "--release")
								else
									table.insert(args, 3, "--release")
								end
							end
						end
						require("rustaceanvim.executors.termopen").execute_command(cmd, args, cwd, opts)
					end,
				},

				-- For full crate test suites (`cargo test --all-targets`)
				crate_test_executor = {
					execute_command = function(cmd, args, cwd, opts)
						if cmd == "cargo" then
							args[1] = "nextest"
							table.insert(args, 2, "run")
							if not vim.tbl_contains(args, "--release") then
								local sep_index = vim.fn.index(args, "--")
								if sep_index ~= -1 then
									table.insert(args, sep_index, "--release")
								else
									table.insert(args, 3, "--release")
								end
							end
						end
						require("rustaceanvim.executors.termopen").execute_command(cmd, args, cwd, opts)
					end,
				},
			},
		}
	end,
}
