{
  # pnpm
  pn = "pnpm";
  px = "pnpx";
  pa = "pnpm add";
  pad = "pnpm add -D";
  prm = "pnpm remove";
  pu = "pnpm update";
  pr = "pnpm run";
  pd = "pnpm dev";
  pb = "pnpm build";
  pt = "pnpm test";
  pw = "pnpm watch";
  pex = "pnpm exec";
  po = "pnpm outdated";
  pls = "pnpm list";
  pwhy = "pnpm why";

  # git
  g = "git";
  gs = "git status";
  gd = "git diff";
  gc = "git commit";
  gp = "git push";
  gl = "git log --oneline -20";
  gco = "git checkout";
  gb = "git branch";
  ga = "git add";
  gaa = "git add -A";

  # files
  ls = "eza --icons --group-directories-first";
  ll = "eza -l --icons --group-directories-first --git";
  la = "eza -la --icons --group-directories-first --git";
  lt = "eza --tree --icons --level=2";
  lta = "eza --tree --icons --level=2 -a";
  l = "eza -l --icons";
  lg = "eza -l --icons --git";
  lm = "eza -l --icons --sort=modified";
  lk = "eza -l --icons --sort=size";
  cat = "bat --paging=never";
  catp = "bat";
  bathelp = "bat --plain --language=help";
  diff = "difft";
  search = ''rg -p --glob "!node_modules/*"'';

  # directories
  ".." = "cd ..";
  "..." = "cd ../..";
  "...." = "cd ../../..";

  # ask before overwriting or deleting
  rm = "rm -i";
  mv = "mv -i";
  cp = "cp -i";

  # misc
  c = "clear";
  h = "history";
  j = "jobs";
  claude-mem = ''bun "$HOME/.claude/plugins/marketplaces/thedotmack/plugin/scripts/worker-service.cjs"'';
}
