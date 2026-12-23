{ pkgs, utils, ... }:
let
  filetype_aliases = /* lua */ ''
    vim.filetype.add({
      extension = {
        MD = "markdown",
      },
    })
  '';
in
{
  extraConfigLua =
    filetype_aliases
    + utils.filetype_configs {
      nix = # lua
        ''
          vim.opt_local.tabstop = 2
          vim.opt_local.shiftwidth = 2
        '';

      man = # lua
        ''
          local go_to_manpage = function()
            local word = vim.fn.expand('<cword>')
            vim.cmd('Man ' .. word)
          end
          vim.keymap.set('n', 'gd', go_to_manpage, { noremap = true, buffer = true })
        '';

      help = # lua
        ''
          local go_to_help = function()
            local line = vim.api.nvim_get_current_line()
            local word = line:match("|([^|]*)|")
            vim.cmd('help ' .. word)
          end
          vim.keymap.set('n', 'gd', go_to_help, { noremap = true, buffer = true })
          vim.keymap.set('n', 'q', "<cmd>q<cr>", { noremap = true, buffer = true })
        '';

      markdown = # lua
        ''
          vim.opt_local.wrap = true
          vim.opt_local.linebreak = true
          vim.opt_local.spell = true
        '';

      gitcommit = # lua
        "vim.opt_local.spell = true";

      typst =
        # not using normal string interpulation so that lua_ls wouldn't think there's a problem
        builtins.replaceStrings
          [ "open_command_string" ]
          [ (if pkgs.stdenv.hostPlatform.isDarwin then "open" else "xdg-open") ] # lua
          ''
            vim.opt_local.wrap = true
            vim.opt_local.linebreak = true
            vim.opt_local.spell = true

            local open_command = "open_command_string"
            vim.keymap.set(
              'n',
              '<leader>lp',
              '<cmd>silent !' .. open_command .. ' target/%:.:r.pdf&<cr>',
              { noremap = true, buffer = true }
            )
          '';

      c = # lua
        ''
          vim.opt_local.tabstop = 2
          vim.opt_local.shiftwidth = 2
        '';
    };
}
