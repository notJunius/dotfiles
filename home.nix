{ config, pkgs, ... }:

{
  home.username = "junius";
  home.homeDirectory = "/home/junius";
  home.stateVersion = "25.05";

  programs.bash = {
    enable = true;
    shellAliases = {
      btw = "echo i use nixos btw";
      nrs = "sudo nixos-rebuild switch";
    };
  };

  programs.ghostty = {
    enable = true;
    settings = {
      theme = "rose-pine-moon";
      font-size = 20;
      background = "#000000";
      background-opacity = 0.85;
      background-blur = false;
      confirm-close-surface = false;
      gtk-titlebar = false;
      font-family = "Iosevka";
    };
  };

  programs.neovim = 
    let
      toLuaFile = file: "lua << EOF\n${builtins.readFile file}\nEOF\n";
    in
    {
    enable = true;

    viAlias = true;
    vimAlias = true;
    vimdiffAlias = true;

    extraLuaConfig = ''
      ${builtins.readFile ./nvim/init.lua}
    '';

    plugins = with pkgs.vimPlugins; [
      {
        plugin = nvim-lspconfig;
        type = "lua";
        config = ''${builtins.readFile ./nvim/plugins/lsp.lua}'';
      }
      {
        plugin = rose-pine;
        type = "lua";
        config = ''${builtins.readFile ./nvim/plugins/colorscheme.lua}'';
      }
      lualine-nvim
      {
        plugin = nvim-autopairs;
        type="lua";
        config = ''${builtins.readFile ./nvim/plugins/autopairs.lua}'';
      }
      {
        plugin = mini-nvim;
        type="lua";
        config = ''${builtins.readFile ./nvim/plugins/mini.lua}'';
      }
      oil-nvim
      luasnip
      friendly-snippets
      nvim-cmp
      vim-nix
    ];
  };
  
  home.packages = with pkgs; [
    bat
    pyright
    ols
    lua-language-server
    iosevka
    ripgrep
    fzf
    nerd-fonts.jetbrains-mono
  ];
}
