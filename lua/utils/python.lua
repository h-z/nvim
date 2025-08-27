-- utils/python.lua
local M = {}

function M.get_python_path(workspace)
	-- 1. If inside activated virtualenv
	if vim.env.VIRTUAL_ENV then
		return vim.env.VIRTUAL_ENV .. "/bin/python"
	end

	-- 2. Else check for `.python-version` (pyenv local)
	local match = vim.fn.findfile(".python-version", workspace .. ";")
	if match ~= "" then
		local venv_name = vim.fn.readfile(match)[1]
		return vim.fn.expand("~/.pyenv/versions/" .. venv_name .. "/bin/python")
	end

	-- 3. Fallback: system python
	return vim.fn.exepath("python3") or "python"
end

return M
