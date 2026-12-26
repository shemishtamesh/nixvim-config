{ inputs, pkgs, ... }:
let
  pkgs-stable = inputs.pkgs-stable.legacyPackages.${pkgs.stdenv.hostPlatform.system};
in
{
  plugins.rustaceanvim = {
    enable = true;
    package = pkgs-stable.vimPlugins.rustaceanvim;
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
