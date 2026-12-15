-- Source-level debugging for C, C++, and Rust via nvim-dap + lldb-dap
return {
  "mfussenegger/nvim-dap",
  dependencies = {
    "rcarriga/nvim-dap-ui",
    "nvim-neotest/nvim-nio",
  },
  keys = {
    { "<leader>db", function() require("dap").toggle_breakpoint() end, desc = "Debug: Toggle breakpoint" },
    { "<leader>dc", function() require("dap").continue() end, desc = "Debug: Start / Continue" },
    { "<leader>di", function() require("dap").step_into() end, desc = "Debug: Step into" },
    { "<leader>do", function() require("dap").step_over() end, desc = "Debug: Step over" },
    { "<leader>dO", function() require("dap").step_out() end, desc = "Debug: Step out" },
    { "<leader>dt", function() require("dap").terminate() end, desc = "Debug: Terminate session" },
    { "<leader>du", function() require("dapui").toggle() end, desc = "Debug: Toggle UI" },
  },
  config = function()
    local dap = require("dap")
    local dapui = require("dapui")

    dapui.setup()

    -- Automatically open and close dap-ui with debug sessions
    dap.listeners.before.attach.dapui_config = function() dapui.open() end
    dap.listeners.before.launch.dapui_config = function() dapui.open() end
    dap.listeners.before.event_terminated.dapui_config = function() dapui.close() end
    dap.listeners.before.event_exited.dapui_config = function() dapui.close() end

    -- Register lldb-dap adapter (from Fedora's lldb package)
    dap.adapters.lldb = {
      type = "executable",
      command = "lldb-dap",
      name = "lldb",
    }

    -- Shared launch configuration for C, C++, and Rust binaries
    local lldb_launch = {
      {
        name = "Launch executable",
        type = "lldb",
        request = "launch",
        program = function()
          local default_dir = vim.fn.isdirectory("target/debug") == 1
              and (vim.fn.getcwd() .. "/target/debug/")
              or (vim.fn.getcwd() .. "/")
          return vim.fn.input("Path to executable: ", default_dir, "file")
        end,
        cwd = "${workspaceFolder}",
        stopOnEntry = false,
        args = {},
      },
    }

    dap.configurations.c = lldb_launch
    dap.configurations.cpp = lldb_launch
    dap.configurations.rust = lldb_launch
  end,
}
