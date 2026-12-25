{
  config,
  lib,
  theme,
  ...
}:
{
  programs.zsh = {
    enable = true;
    dotDir = "${config.xdg.configHome}/zsh";

    history = {
      path = "${config.xdg.stateHome}/zsh/history";
      size = 50000;
      save = 50000;
      extended = true;
      expireDuplicatesFirst = true;
      ignoreDups = true;
      ignoreSpace = true;
      share = true;
    };
    setOptions = [
      "HIST_VERIFY"
      "HIST_REDUCE_BLANKS"
    ];

    autosuggestion = {
      enable = true;
      strategy = [
        "history"
        "completion"
      ];
    };
    fastSyntaxHighlighting.enable = true;

    shellAliases = import ./zsh/aliases.nix;

    initContent = lib.mkMerge [
      (builtins.readFile ./zsh/completion.zsh)
      (builtins.readFile ./zsh/keybindings.zsh)
      (builtins.readFile ./zsh/functions.zsh)
    ];
  };

  programs.starship.enable = true;

  # Better history search on Ctrl+R; the Up arrow keeps its normal behaviour.
  programs.atuin = {
    enable = true;
    flags = [ "--disable-up-arrow" ];
  };

  programs.zoxide.enable = true;

  programs.eza = {
    enable = true;
    enableZshIntegration = false; # aliases are in zsh/aliases.nix
  };

  programs.fzf =
    let
      files = "fd --type f --hidden --follow --exclude .git";
    in
    {
      enable = true;
      defaultCommand = files;
      defaultOptions = [
        "--height=40%"
        "--layout=reverse"
        "--border"
        "--info=inline"
        "--margin=1"
        "--padding=1"
      ];
      fileWidget = {
        command = files;
        options = [
          "--preview 'bat -n --color=always {}'"
          "--bind 'ctrl-/:change-preview-window(down|hidden|)'"
        ];
      };
      historyWidget.command = ""; # atuin owns Ctrl+R
      changeDirWidget = {
        command = "fd --type d --hidden --follow --exclude .git";
        options = [ "--preview 'eza --tree --icons --level=2 {}'" ];
      };
      colors = with theme.palette; {
        "bg+" = surface;
        bg = base;
        "fg+" = text;
        fg = text;
        "hl+" = red;
        hl = red;
        header = red;
        info = accent;
        prompt = accent;
        marker = cursor;
        pointer = cursor;
        spinner = cursor;
      };
    };

  home.sessionVariables = {
    MANPAGER = "sh -c 'col -bx | bat -l man -p'";
    MANROFFOPT = "-c";
  };
}
