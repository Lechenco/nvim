local M = {}

local function setup(opts)
	local pickers = require("telescope.pickers")
	local finders = require("telescope.finders")
	local conf = require("telescope.config").values
	local actions = require("telescope.actions")
	local action_state = require("telescope.actions.state")

	local dir = (opts or {}).templates_dir or vim.fn.expand("~/.config/nvim/templates")

	local function get_current_dir()
		local current_file = vim.fn.expand("%:p")
		local target_dir
		if current_file and current_file ~= "" then
			target_dir = vim.fn.fnamemodify(current_file, ":h")
		else
			target_dir = vim.fn.getcwd()
		end

        return target_dir
	end

	local function apply(template_path)
		vim.ui.input({ prompt = "New file name: " }, function(name)
			if name and name ~= "" then
				local current_dir = get_current_dir()
				local full_path = vim.fn.fnamemodify(current_dir .. "/" .. name, ":p")

				vim.cmd("edit " .. full_path)
				vim.cmd("0r " .. template_path)
			end
		end)
	end

	local function pick()
		local templates = vim.fn.globpath(dir, "*", false, true)
		if #templates == 0 then
			vim.notify("No templates founded in " .. dir, vim.log.levels.WARN)
			return
		end

		pickers
			.new({}, {
				prompt_title = "Templates",
				finder = finders.new_table({
					results = templates,
					entry_maker = function(e)
						return { value = e, display = vim.fn.fnamemodify(e, ":t"), ordinal = e, path = e }
					end,
				}),
				sorter = conf.generic_sorter({}),
				previewer = conf.file_previewer({}),
				attach_mappings = function(bufnr)
					actions.select_default:replace(function()
						local entry = action_state.get_selected_entry()
						actions.close(bufnr)
						apply(entry.value)
					end)
					return true
				end,
			})
			:find()
	end

	vim.keymap.set("n", (opts or {}).keymap or "<leader>nt", pick)
end

return { setup = setup, _M = M }
