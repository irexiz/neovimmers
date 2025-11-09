{pkgs, ...}: {
  programs.neovim = {
    enable = true;
    package = pkgs.neovim-unwrapped;
    viAlias = true;
    vimAlias = true;
    extraPackages = with pkgs; [
      lua-language-server
      nil
      rust-analyzer
      nodePackages.typescript-language-server
      pyright
      pgformatter
      stylua
      alejandra
      rustfmt
      nodePackages.prettier
      black
      sqlfluff
      buf

      ripgrep
      fd
      git
    ];
    extraLuaPackages = luaPackages: [
    ];
  };

  home.file = {
    ".config/nvim/init.lua".source = ./init.lua;
    ".config/nvim/lua".source = ./lua;
    ".config/nvim/colors".source = ./colors;
  };
}
