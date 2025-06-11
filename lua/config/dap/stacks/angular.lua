local M = {}

local dap = require("dap")

M.setup = function()
  --M.build_command = "npm install --legacy-peer-deps && npx gulp vsDebugServerBundle && mv dist out"
  vim.notify("Current workspaceFolder (plugin): " .. vim.fn.stdpath("data") .. "/lazy/vscode-chrome-debug/out/src/chromeDebug.js", vim.log.levels.INFO)

  dap.adapters.chrome = {
    type = "executable",
    command = "node",
    args = {vim.fn.stdpath("data") .. "/lazy/vscode-chrome-debug/out/src/chromeDebug.js"} -- TODO adjust
  }

  dap.configurations.javascript = { -- change this to javascript if needed
    {
      type = "chrome",
      request = "attach",
      program = "${file}",
      cwd = vim.fn.getcwd(),
      sourceMaps = true,
      protocol = "inspector",
      port = 9222,
      webRoot = "${workspaceFolder}"
    }
  }

  dap.configurations.typescript = { -- change to typescript if needed
    {
      type = "chrome",
      request = "attach",
      program = "${file}",
      cwd = vim.fn.getcwd(),
      sourceMaps = true,
      protocol = "inspector",
      port = 9222,
      webRoot = "${workspaceFolder}"
    }
  }
end

return M
--remote-debugging-port=9222 --headless=new

