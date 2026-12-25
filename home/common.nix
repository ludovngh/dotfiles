# Everything that should feel the same on Conveo OS and on the Mac.
{
  config,
  lib,
  pkgs,
  theme,
  ...
}:
{
  imports = [
    ./shell.nix
    ./git.nix
    ./claude.nix
  ];

  # Personal tools only. A repo's own toolchain (Node, pnpm, Terraform, ...)
  # belongs in that repo's flake, loaded by direnv.
  home.packages = with pkgs; [
    aichat
    bun
    cloudflared
    eksctl
    fd
    gcx
    glow
    go
    httpie
    k9s
    kubernetes-helm
    lazydocker
    pulumi
    ripgrep
    sops
    tlrc
    tmux
    uv
  ];

  programs = {
    bat = {
      enable = true;
      config.theme = theme.bat;
    };
    btop = {
      enable = true;
      settings = {
        color_theme = theme.btop;
        theme_background = false;
      };
    };
    lazygit.enable = true;
    home-manager.enable = true;
  };

  xdg.enable = true;
  news.display = "silent";

  home.sessionVariables.PNPM_HOME = "${config.xdg.dataHome}/pnpm";
  home.sessionPath = [
    "${config.home.homeDirectory}/.local/bin"
    config.home.sessionVariables.PNPM_HOME
  ];

  home.file = lib.genAttrs' [ "ports" "update-all" ] (
    name: lib.nameValuePair ".local/bin/${name}" { source = ../bin/${name}; }
  );
}
