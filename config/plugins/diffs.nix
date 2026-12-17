{ pkgs, ... }:
{
  extraPlugins = [
    (pkgs.vimUtils.buildVimPlugin {
      pname = "diffs";
      version = "latest";
      src = pkgs.fetchFromGitHub {
        owner = "barrettruth";
        repo = "diffs.nvim";
        rev = "main";
        sha256 = "sha256-yOobysBrM8ke9az4edPyVrbSHNySFdKq/9FPym1Oh5w=";
      };
    })
  ];
  extraConfigLua = /* lua */ ''
    vim.filetype.add({
      extension = {
        ipynb = function(_, bufnr)
          if bufnr == -1 then
            return "python"
          end
        end,
      },
    })

    vim.g.diffs = {
      integrations = {
        neogit = true,
        gitsigns = true,
      }
    }
  '';
}
