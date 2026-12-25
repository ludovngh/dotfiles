# Kiro Crew (https://github.com/kirodotdev/KiroCrew) installs and updates itself
# in ~/.kiro. This adds only what it can't set up on NixOS: a user service (its
# own installer writes to /etc) and the adapter that lets it run Claude Code.
{ config, pkgs, ... }:
let
  # Use the OS's claude, which stays current, instead of a second copy.
  claude-agent-acp = pkgs.claude-agent-acp.override {
    claude-code = pkgs.writeShellScriptBin "claude" ''exec /run/current-system/sw/bin/claude "$@"'';
  };
  kirocrew = "${config.home.homeDirectory}/.kiro/crew-venv-current/bin/kirocrew";
  # Its sandbox replaces git's own core.sshCommand, and with it Coder's sign-in,
  # unless this variable is set.
  gitSsh = "coder gitssh --";
in
{
  home.packages = [
    claude-agent-acp
    pkgs.openssl # `kirocrew update` checks signatures with it
  ];

  home.sessionVariables.GIT_SSH_COMMAND = gitSsh; # for `kirocrew chat`

  # Same settings as `kirocrew service install` writes, so `kirocrew restart`,
  # `stop`, `logs` and `service status` work with it.
  systemd.user.services.kirocrew = {
    Unit = {
      Description = "Kiro Crew gateway (dashboard + Slack + cron)";
      Documentation = "https://github.com/kirodotdev/KiroCrew";
      ConditionPathExists = kirocrew;
      StartLimitBurst = 3;
      StartLimitIntervalSec = 300;
    };
    Service = {
      WorkingDirectory = config.home.homeDirectory;
      ExecStart = "${kirocrew} gateway --no-open";
      Restart = "always";
      RestartSec = 10;
      RestartPreventExitStatus = 78; # another gateway already serves this data
      TimeoutStopSec = 20;
      LimitNOFILE = 65536;
      LimitCORE = 0;
      SyslogLevelPrefix = false;
      # Coder and GitHub sign-in, which login shells get from /etc/set-environment.
      EnvironmentFile = "-/var/lib/coder-workspace/env";
      Environment = [
        "PATH=${config.home.homeDirectory}/.local/bin:${config.home.profileDirectory}/bin:/run/wrappers/bin:/var/lib/coder-workspace/bin:/run/current-system/sw/bin"
        "LANG=C.UTF-8"
        "LC_ALL=C.UTF-8"
        "KIROCREW_SERVICE_MANAGED=1"
        "KIROCREW_PORT=7779" # the Mac app's remote uses this port; it isn't a config.json setting
        "\"GIT_SSH_COMMAND=${gitSsh}\""
      ];
    };
    Install.WantedBy = [ "default.target" ];
  };
}
