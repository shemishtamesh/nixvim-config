{ pkgs, ... }:
{
  plugins.rustaceanvim = {
    enable = true;
    settings.dap.configuration = {
      name = "Rust debug client";
      type = "codelldb";
      request = "launch";
      stopOnEntry = false;
      sourceLanguages = [ "rust" ];
      # ignore terminal resize signal
      preRunCommands = [ "process handle SIGWINCH -s false -n false -p true" ];
    };
  };
  extraPackages = with pkgs; [
    cargo
    rustc
  ];
}
