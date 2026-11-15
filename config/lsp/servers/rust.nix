{ pkgs, ... }:
{
  plugins.rustaceanvim = {
    enable = true;
    settings.dap.configuration = {
      name = "Rust debug client";
      type = "lldb";
      request = "launch";
      stopOnEntry = false;
      console = "integratedTerminal";
      # ignore terminal resize signal
      preRunCommands = [ "process handle SIGWINCH -s false -n false -p true" ];
    };
  };
  extraPackages = with pkgs; [
    cargo
    rustc
  ];
}
