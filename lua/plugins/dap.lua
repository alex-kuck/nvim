local function for_debug_ui(action)
  return function(session)
    -- IntelliJ also uses DAP for plain runs, which already have their own output panel.
    if session.config.type ~= "intellij_jvm" or session.config.noDebug ~= true then
      action({})
    end
  end
end

return {
  {
    "rcarriga/nvim-dap-ui",
    config = function(_, opts)
      local dap = require("dap")
      local dapui = require("dapui")
      dapui.setup(opts)
      dap.listeners.after.event_initialized.dapui_config = for_debug_ui(dapui.open)
      dap.listeners.before.event_terminated.dapui_config = for_debug_ui(dapui.close)
      dap.listeners.before.event_exited.dapui_config = for_debug_ui(dapui.close)
    end,
  },
}
