-- rustaceanvim always sets cwd = workspaceRoot, but Rust tests resolve relative
-- paths from the crate root. Wraps dap.run to fix cwd for test binaries
-- (in target/*/deps/) by matching the binary target name via cargo metadata.
local function patch_dap_run_for_rust_tests(dap)
	local orig_run = dap.run
	dap.run = function(cfg, opts)
		if cfg.program and cfg.program:find("/target/.-/deps/") then
			local bin = vim.fn.fnamemodify(cfg.program, ":t")
			local target_name = bin:match("^(.-)%-[0-9a-f]+$") or bin
			local ok, meta = pcall(vim.fn.json_decode, vim.fn.system("cargo metadata --format-version 1 --no-deps 2>/dev/null"))
			if ok and meta then
				for _, pkg in ipairs(meta.packages or {}) do
					for _, t in ipairs(pkg.targets or {}) do
						if t.name:gsub("%-", "_") == target_name then
							cfg = vim.deepcopy(cfg)
							cfg.cwd = vim.fn.fnamemodify(pkg.manifest_path, ":h")
							goto done
						end
					end
				end
				::done::
			end
		end
		return orig_run(cfg, opts)
	end
end

return {
	{
		"mfussenegger/nvim-dap",
		dependencies = {
			"igorlfs/nvim-dap-view",
			{ "theHamsta/nvim-dap-virtual-text", opts = { enabled = true } },
		},
		config = function()
			local dap = require("dap")
			local dv = require("dap-view")
			dv.setup()

			dap.listeners.after.event_initialized["dap_view_config"] = function()
				dv.open()
			end

			vim.api.nvim_set_hl(0, "DapBreakpoint", { ctermbg = 0, fg = "#b91c1c" })
			vim.api.nvim_set_hl(0, "DapLogPoint", { ctermbg = 0, fg = "#61afef" })
			vim.api.nvim_set_hl(0, "DapStopped", { ctermbg = 0, fg = "#98c379", bold = true })
			vim.fn.sign_define("DapBreakpoint", { text = "🔴", numhl = "DapBreakpoint" })
			vim.fn.sign_define("DapBreakpointCondition", { text = "🔴", linehl = "DapBreakpoint", numhl = "DapBreakpoint" })
			vim.fn.sign_define("DapBreakpointRejected", { text = "🔘", linehl = "DapBreakpoint", numhl = "DapBreakpoint" })
			vim.fn.sign_define("DapStopped", { text = "🟢", linehl = "DapStopped", numhl = "DapStopped" })
			vim.fn.sign_define("DapLogPoint", { text = "🟣", linehl = "DapLogPoint", numhl = "DapLogPoint" })

			patch_dap_run_for_rust_tests(dap)

			vim.keymap.set("n", "<leader>b", dap.toggle_breakpoint)
			vim.keymap.set("n", "<leader>gb", dap.run_to_cursor)
			vim.keymap.set("n", "<leader>?", function()
				require("dap.ui.widgets").hover()
			end)
			vim.keymap.set("n", "<F1>", dap.continue)
			vim.keymap.set("n", "<F2>", dap.step_into)
			vim.keymap.set("n", "<F3>", dap.step_over)
			vim.keymap.set("n", "<F4>", dap.step_out)
			vim.keymap.set("n", "<F5>", dap.step_back)
			vim.keymap.set("n", "<F9>", dap.restart)
			vim.keymap.set("n", "<F10>", dap.terminate)

			local codelldb = vim.fn.stdpath("data") .. "/mason/packages/codelldb/extension/adapter/codelldb"
			if vim.fn.filereadable(codelldb) ~= 1 then
				vim.notify("codelldb not found. Please install it using :MasonInstall codelldb", vim.log.levels.WARN)
			end
			dap.adapters.lldb = {
				type = "executable",
				port = "${port}",
				executable = { command = codelldb, args = { "--port", "${port}" } },
			}

			vim.keymap.set("n", "<F6>", function()
				if vim.fn.filereadable(".vscode/launch.json") == 1 then
					require("dap.ext.vscode").load_launchjs(nil, { lldb = { "rust", "c", "cpp" } })
				else
					local cfg = {
						{ name = "Launch", type = "codelldb", request = "launch", cwd = "${workspaceFolder}",
						  program = function() return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file") end },
					}
					for _, ft in ipairs({ "c", "cpp", "rust", "asm" }) do dap.configurations[ft] = cfg end
				end
				dap.continue()
			end)
		end,
	},
}
