{ pkgs, config, ... }:
let
  yarnGrammar = pkgs.tree-sitter.buildGrammar {
    language = "yarn";
    version = "0-unstable-08689e2";
    src = pkgs.fetchurl {
      name = "tree-sitter-yarn.tar.gz";
      url = "https://codeload.github.com/lpnh/tree-sitter-yarn/tar.gz/08689e215e5a14113d6883edb30746103a65ddfd";
      hash = "sha256-hzcv7YPPZF+Y7Z/8vKFROLv9gxWTwImgQzPQpM15xuw=";
    };
  };
in
{
  plugins.treesitter.grammarPackages = config.plugins.treesitter.package.allGrammars ++ [
    yarnGrammar
  ];

  extraConfigLua = ''
    vim.filetype.add({
      extension = { yarn = "yarn", yarnproject = "jsonc" },
      pattern = { [".*%.yarn%.txt"] = "yarn" },
    })
  '';

  autoCmd = [
    {
      event = "FileType";
      pattern = "yarn";
      callback.__raw = ''function() vim.treesitter.start() end'';
    }
  ];
}
