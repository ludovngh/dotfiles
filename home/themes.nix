# Colours for the tools that don't simply follow the terminal's own palette.
# Pick one per machine in flake.nix.
let
  catppuccin = flavour: palette: {
    inherit palette;
    bat = "Catppuccin ${flavour}";
    # btop ships no Catppuccin theme; TTY uses the terminal's colours.
    btop = "TTY";
    neovim = {
      plugin = "catppuccin/nvim";
      name = "catppuccin";
      colorscheme = "catppuccin-${builtins.replaceStrings [ "F" "M" ] [ "f" "m" ] flavour}";
      transparentOption = "transparent_background";
    };
  };
in
{
  catppuccin-frappe = catppuccin "Frappe" {
    base = "#303446";
    surface = "#414559";
    text = "#c6d0f5";
    red = "#e78284";
    green = "#a6d189";
    yellow = "#e5c890";
    blue = "#8caaee";
    accent = "#ca9ee6";
    cursor = "#f2d5cf";
  };

  catppuccin-mocha = catppuccin "Mocha" {
    base = "#1e1e2e";
    surface = "#313244";
    text = "#cdd6f4";
    red = "#f38ba8";
    green = "#a6e3a1";
    yellow = "#f9e2af";
    blue = "#89b4fa";
    accent = "#cba6f7";
    cursor = "#f5e0dc";
  };

  tokyo-night = {
    palette = {
      base = "#1a1b26";
      surface = "#292e42";
      text = "#a9b1d6";
      red = "#f7768e";
      green = "#9ece6a";
      yellow = "#e0af68";
      blue = "#7aa2f7";
      accent = "#ad8ee6";
      cursor = "#c0caf5";
    };
    bat = "ansi";
    btop = "tokyo-night";
    neovim = {
      plugin = "folke/tokyonight.nvim";
      name = "tokyonight";
      colorscheme = "tokyonight-night";
      transparentOption = "transparent";
    };
  };
}
