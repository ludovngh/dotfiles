# Conveo OS workspaces: the terminal side of Omarchy (https://omarchy.org).
#
# The OS already provides git, gh, jq, node, pnpm, docker, awscli, kubectl,
# ffmpeg, claude, codex, herdr, rex and the direnv hook, and keeps them current.
# Don't repeat them here: a copy in this profile would shadow the updated one.
{
  config,
  lib,
  pkgs,
  theme,
  ...
}:
let
  inherit (theme) neovim;
in
{
  imports = [ ./conveo-os/kirocrew.nix ];

  home.packages = [ pkgs.lsof ];

  # /etc/zshrc has already run compinit, over this profile's completions too.
  programs.zsh.completionInit = "";

  programs.zsh.shellAliases = {
    d = "docker";
    t = "tmux attach || tmux new -s Work";
    cx = "claude";
  };
  programs.zsh.initContent = lib.mkAfter (builtins.readFile ./conveo-os/functions.zsh);

  programs.git = {
    package = null; # the OS provides it
    # The template writes identity, signing and GitHub auth to ~/.gitconfig, which
    # wins over the file managed here, so none of that belongs in this repo.
    settings = {
      push.autoSetupRemote = true;
      diff.algorithm = "histogram";
      commit.verbose = true;
      column.ui = "auto";
      branch.sort = "-committerdate";
      tag.sort = "-version:refname";
    };
  };

  # Omarchy's prompt, plus the AWS profile so it's obvious when it is prod.
  programs.starship.settings = {
    add_newline = true;
    command_timeout = 200;
    format = "[$directory$git_branch$git_status$aws]($style)$character";
    character = {
      success_symbol = "[❯](bold cyan)";
      error_symbol = "[✗](bold cyan)";
    };
    directory = {
      truncation_length = 2;
      truncation_symbol = "…/";
      repo_root_style = "bold cyan";
      repo_root_format = "[$repo_root]($repo_root_style)[$path]($style)[$read_only]($read_only_style) ";
    };
    git_branch = {
      format = "[$branch]($style) ";
      style = "italic cyan";
    };
    git_status = {
      format = "[$all_status$ahead_behind]($style)";
      style = "cyan";
      ahead = "⇡\${count} ";
      behind = "⇣\${count} ";
      diverged = "⇕⇡\${ahead_count}⇣\${behind_count} ";
      conflicted = "= ";
      untracked = "? ";
      modified = "! ";
      up_to_date = "";
      stashed = "";
      staged = "+ ";
      renamed = "";
      deleted = "";
    };
    aws = {
      # The OS always sets AWS_REGION, so only the profile is worth showing.
      force_display = true;
      format = "([aws:$profile]($style) )";
      style = "yellow";
    };
  };

  xdg.configFile = {
    "herdr/config.toml".source = ./conveo-os/herdr.toml;
    "rex/init.lua".source = ./conveo-os/rex.lua;
    "tmux/tmux.conf".text = lib.concatLines [
      (builtins.readFile ./conveo-os/tmux.conf)
      # Last on purpose: continuum hooks its autosave into status-right.
      "run-shell ${pkgs.tmuxPlugins.resurrect.rtp}"
      "run-shell ${pkgs.tmuxPlugins.continuum.rtp}"
    ];
  };

  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
    withRuby = false;
    withPython3 = false;
    extraPackages = [ pkgs.tree-sitter ];
    initLua = ''
      -- Which plugin draws the theme comes from home/themes.nix.
      local theme = {
        plugin = "${neovim.plugin}",
        name = "${neovim.name}",
        colorscheme = "${neovim.colorscheme}",
        opts = { ${neovim.transparentOption} = true },
      }
    ''
    + builtins.readFile ./conveo-os/nvim.lua;
  };

  # Lets herdr show what each Claude session is doing. herdr owns this hook and
  # updates it, so only install it when it is missing.
  home.activation.herdrClaudeHook = lib.hm.dag.entryAfter [ "claudeSettings" ] ''
    herdr=/run/current-system/sw/bin/herdr
    if [[ -x "$herdr" && ! -e "$HOME/.claude/hooks/herdr-agent-state.sh" ]]; then
      run "$herdr" integration install claude || warnEcho "herdr's Claude hook was not installed"
    fi
  '';
}
