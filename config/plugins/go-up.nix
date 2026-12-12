{ pkgs, ... }:

{
  extraPlugins = with pkgs; [
    (vimUtils.buildVimPlugin {
      pname = "go-up";
      version = "latest";
      src = fetchFromGitHub {
        owner = "nullromo";
        repo = "go-up.nvim";
        rev = "main";
        sha256 = "sha256-AnLBX0CJz6xL1ZmAvcewbfORY3Nd//YLIkPpi5S9dak=";
      };
    })
  ];

  extraConfigLua = ''
    require('go-up').setup({
        respectSplitkeep = true,
        respectScrolloff = true,
        respectSmoothscroll = true,
    })
  '';
}
