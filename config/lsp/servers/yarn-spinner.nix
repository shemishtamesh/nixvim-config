{ pkgs, ... }:
let
  server = pkgs.runCommand "yarn-spinner-language-server-3.3.238" {
    src = pkgs.fetchurl {
      name = "yarn-spinner-3.3.238.vsix";
      url = "https://marketplace.visualstudio.com/_apis/public/gallery/publishers/SecretLab/vsextensions/yarn-spinner/3.3.238/vspackage";
      curlOptsList = [ "--compressed" ];
      hash = "sha256-SYK800DQlrusS8m/9CwejqbokjXOvQVoAyp+ifK1ZN0=";
    };
    nativeBuildInputs = [ pkgs.unzip ];
  } ''
    unzip -q "$src" 'extension/out/language-server/*' 'extension/out/compiler-service/*'
    mkdir -p "$out"
    cp -r extension/out/{language-server,compiler-service} "$out/"
  '';
in
{
  lsp.servers.yarn_spinner = {
    enable = true;
    config = {
      cmd = [
        "${pkgs.nodejs}/bin/node"
        "${server}/language-server/server.js"
        "--stdio"
      ];
      cmd_env.DOTNET_PATH = "${pkgs.dotnetCorePackages.runtime_10_0}/bin/dotnet";
      filetypes = [ "yarn" ];
      handlers."workspace/foldingRange/refresh".__raw = ''function() return vim.NIL end'';
      root_dir.__raw = ''
        function(bufnr, on_dir)
          on_dir(vim.fs.root(bufnr, function(name)
            return name:match("%.yarnproject$") ~= nil or name == ".git"
          end) or vim.fs.dirname(vim.api.nvim_buf_get_name(bufnr)))
        end
      '';
    };
  };
}
