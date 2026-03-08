{ config, pkgs, inputs, ... }:

{

  programs.home-manager.enable = true;

  home.username = "montony";
  home.homeDirectory = "/home/montony";
  home.stateVersion = "25.11";

  # nixpkgs.config.allowUnfree = true;
  fonts.fontconfig.enable = true;

  # Packages
  home.packages = with pkgs; [
    # reaper
    p7zip
    lmms
    cmatrix
    hyprshot
    dunst
    go
    firefox
    yazi
    nautilus
    telegram-desktop
    libreoffice
    starship
    logseq
    prismlauncher
  ];

  # Shell
  programs.fish = {
    enable = true;
    
    shellInit = ''
       starship init fish | source
    '';

    interactiveShellInit = ''
      set -g fish_greeting ""
    '';
  };

  programs.starship.enable = true;
  
  # Terminal
  programs.foot.enable = true;

  # Editor
  programs.neovim = {
    enable = true;

    plugins = with pkgs.vimPlugins; [
      nvim-lspconfig
      nvim-treesitter
      telescope-nvim
      nvim-cmp
      cmp-nvim-lsp
      luasnip
      nvim-autopairs
    ];

    extraPackages = with pkgs; [
      # C/C++
      clang-tools

      # Go
      gopls
      delve

      # Java
      jdt-language-server
    ];
    };

  # File Manager
  programs.yazi.enable = true;

  # Wayland
  wayland.windowManager.hyprland = {
    enable = true;
    systemd.enable = false;
  };

  programs.waybar.enable = true;
}

