{ lib, pkgs, ... }:
{
  home.file = {
    # One set of rules for every agent. Link only the file: ~/.pi and ~/.codex
    # also hold logins and sessions.
    ".claude/CLAUDE.md".source = ./claude/CLAUDE.md;
    ".codex/AGENTS.md".source = ./claude/CLAUDE.md;
    ".pi/agent/AGENTS.md".source = ./claude/CLAUDE.md;
    ".claude/skills/herdr/SKILL.md".source = ./claude/skills/herdr/SKILL.md;
  };

  # Claude Code, plugins and herdr all write to settings.json, so it can't be a
  # read-only link. Merge ours over it instead: our keys win, theirs survive.
  home.activation.claudeSettings = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    settings="$HOME/.claude/settings.json"
    current=$(cat "$settings" 2>/dev/null || true)
    [[ -n "$current" ]] || current='{}'
    if merged=$(${lib.getExe pkgs.jq} -s '.[0] * .[1]' <(echo "$current") ${./claude/settings.json}); then
      if [[ "$merged" != "$current" ]]; then
        run install -D -m 0600 <(echo "$merged") "$settings"
      fi
    else
      warnEcho "~/.claude/settings.json is not valid JSON, leaving it alone"
    fi
  '';
}
