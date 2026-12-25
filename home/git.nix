{ theme, lib, ... }:
{
  programs.git = {
    enable = true;
    ignores = [
      "**/.claude/settings.local.json"
      ".planning/"
    ];
    settings = {
      init.defaultBranch = "main";
      core.autocrlf = "input";
      pull.rebase = true;
      rebase.autoStash = true;
      merge.conflictStyle = "diff3";
      diff.colorMoved = "default";
      alias = {
        st = "status";
        co = "checkout";
        br = "branch";
        ci = "commit";
        unstage = "reset HEAD --";
        last = "log -1 HEAD";
        lg = "log --oneline --graph --decorate -20";
      };
    };
  };

  programs.delta = {
    enable = true;
    enableGitIntegration = true;
    options = {
      navigate = true; # n/N jump between diff sections
      side-by-side = true;
      line-numbers = true;
      syntax-theme = lib.mkDefault theme.bat;
    };
  };

  # Syntax-aware diffs on demand: git difftool
  programs.difftastic = {
    enable = true;
    git = {
      enable = true;
      mode = "difftool";
    };
  };
}
