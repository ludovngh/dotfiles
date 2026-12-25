# The Mac. GUI apps stay in Homebrew (Brewfile); everything else comes from here.
{
  config,
  lib,
  pkgs,
  theme,
  ...
}:
let
  onePassword = "${config.home.homeDirectory}/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock";
in
{
  # What Conveo OS provides on the workspace.
  home.packages = with pkgs; [
    awscli2
    docker-compose
    ffmpeg
    gh
    herdr
    jq
    kubectl
    nerd-fonts.fira-code
    nerd-fonts.jetbrains-mono
    nodejs
    pnpm
    postgresql # psql
  ];

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  programs.zsh = {
    # In .zprofile, so that Nix's PATH entries, added in zshrc, come first.
    profileExtra = ''
      eval "$(/opt/homebrew/bin/brew shellenv)"
    '';
    initContent = ''
      [[ -f "$HOME/.config/op/plugins.sh" ]] && source "$HOME/.config/op/plugins.sh"
    '';
  };

  home.sessionVariables.SSH_AUTH_SOCK = onePassword;

  programs.git = {
    settings = {
      core.editor = "code --wait";
      user = {
        name = "Ludovic Vannoorenberghe";
        email = "ludovic.v@me.com";
      };
    };
    signing = {
      format = "ssh";
      key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIN/vTzT7hRPxNoVsxMo8TCJbCSSuG13Z3gHApixtRFv3";
      signer = "/Applications/1Password.app/Contents/MacOS/op-ssh-sign";
      signByDefault = true;
    };
  };
  programs.delta.options.syntax-theme = "Dracula";

  programs.starship = {
    presets = [ "bracketed-segments" ];
    settings = {
      palette = "theme";
      palettes.theme = lib.getAttrs [ "red" "green" "yellow" "blue" ] theme.palette;
    };
  };

  xdg.configFile = {
    "ghostty/config".source = ./mac/ghostty.conf;
    "ssh/config".source = ./mac/ssh.conf;
    "tmux/tmux.conf".text = lib.concatLines (
      [ (builtins.readFile ./mac/tmux.conf) ]
      ++ map (plugin: "run-shell ${plugin.rtp}") (
        with pkgs.tmuxPlugins;
        [
          sensible
          yank
          resurrect
          continuum
        ]
      )
    );
  };

  # ~/.ssh/config stays a normal file, because Coder and others append to it.
  home.activation.sshInclude = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    config="$HOME/.ssh/config"
    if ! grep -qs 'Include.*\.config/ssh/config' "$config"; then
      run install -d -m 0700 "$HOME/.ssh"
      run install -m 0600 <(echo "Include $HOME/.config/ssh/config"; echo; cat "$config" 2>/dev/null || true) "$config.new"
      run mv "$config.new" "$config"
    fi
  '';

  home.file = lib.genAttrs' [ "cleanup" "macos-defaults" "macos-touchid-sudo" ] (
    name: lib.nameValuePair ".local/bin/${name}" { source = ../bin/${name}; }
  );
}
