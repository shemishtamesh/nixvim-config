{ config, lib, utils, pkgs, inputs, ... }:
let
  pkgs-stable = inputs.pkgs-stable.legacyPackages.${pkgs.stdenv.hostPlatform.system};
in
{
  plugins = {
    dap.enable = true;
    dap-ui.enable = true;
    dap-virtual-text.enable = true;

    dap-python = {
      enable = true;
      adapterPythonPath = lib.getExe (pkgs-stable.python3.withPackages (ps: [ ps.debugpy ]));
    };
    dap-go.enable = true;
  };
  keymaps = [
    (lib.mkIf config.plugins.dap.enable (
      utils.map "n" "<leader>dl"
        (if config.plugins.telescope.enable then
          "<cmd>Telescope dap list_breakpoints<cr>"
        else
          "<cmd>lua require('dap').list_breakpoints()<cr>"
        )
        { desc = "List breakpoints"; }
    ))
    (utils.map "n" "<leader>db" "<cmd>lua require('dap').toggle_breakpoint()<cr>" { desc = "Toggle breakpoint"; })
    (utils.map "n" "<leader>dB" "<cmd>lua require('dap').set_breakpoint(vim.fn.input('Condition: '))<cr>" { desc = "Conditional breakpoint"; })
    (utils.map "n" "<leader>dc" "<cmd>lua require('dap').continue()<cr>" { desc = "Continue debugger"; })
    (utils.map "n" "<leader>ds" "<cmd>lua require('dap').run_to_cursor()<cr>" { desc = "Run to cursor"; })
    (utils.map "n" "<leader>di" "<cmd>lua require('dap').step_into()<cr>" { desc = "Step into"; })
    (utils.map "n" "<leader>do" "<cmd>lua require('dap').step_over()<cr>" { desc = "Step over"; })
    (utils.map "n" "<leader>du" "<cmd>lua require('dap').step_out()<cr>" { desc = "Step out"; })
    (utils.map "n" "<leader>da" "<cmd>lua require('dap').step_back()<cr>" { desc = "Step back"; })
    (utils.map "n" "<leader>dr" "<cmd>lua require('dap').restart()<cr>" { desc = "Restart debugger"; })
    (utils.map "n" "<leader>dt" "<cmd>lua require('dap').terminate()<cr>" { desc = "Terminate debugger"; })
    (utils.map "n" "<leader>dk" "<cmd>lua require('dapui').eval(nil, {enter = true})<cr>" { desc = "Evaluate expression"; })
  ];
  extraConfigLua = ''
    require('dap').listeners.before.attach.dapui_config = function()
      require('dapui').open()
    end
    require('dap').listeners.before.launch.dapui_config = function()
      require('dapui').open()
    end
    require('dap').listeners.before.event_terminated.dapui_config = function()
      require('dapui').close()
    end
    require('dap').listeners.before.event_exited.dapui_config = function()
      require('dapui').close()
    end
  '';
  extraPackages = [ pkgs-stable.lldb ];
}
