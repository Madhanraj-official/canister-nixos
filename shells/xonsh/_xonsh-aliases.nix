{
  # ============================================================
  # NAVIGATION
  # ============================================================

  ".." = ["cd" ".."];
  "..." = ["cd" "../.."];
  "...." = ["cd" "../../.."];
  "....." = ["cd" "../../../.."];

  c = ["clear"];
  tree = ["eza" "--tree" "--icons"];

  # ============================================================
  # FILES
  # ============================================================

  ls = ["eza" "--icons" "--group-directories-first"];
  la = ["eza" "-a" "--icons" "--group-directories-first"];
  ll = ["eza" "-la" "--icons" "--git" "--group-directories-first"];
  lh = ["eza" "-lh" "--group-directories-first"];
  lt = ["eza" "--tree" "--level=2" "--icons"];
  lg = ["eza" "-l" "--git" "--group-directories-first"];

  cp = ["env" "cp" "-iv"];
  mv = ["env" "mv" "-iv"];
  rm = ["env" "rm" "-iv"];
  mkdir = ["env" "mkdir" "-pv"];

  cat = ["bat" "--paging=never"];
  catp = ["bat"];
  find = ["fd"];
  grep = ["rg"];
  sed = ["sd"];
  df = ["duf"];
  du = ["dust"];
  top = ["btop"];
  htop = ["btop"];

  # ============================================================
  # GIT
  # ============================================================

  g = ["git"];
  gs = ["git" "status"];
  ga = ["git" "add"];
  gaa = ["git" "add" "."];
  gc = ["git" "commit" "-m"];
  gb = ["git" "branch"];
  gcb = ["git" "checkout" "-b"];
  gco = ["git" "checkout"];
  gd = ["git" "diff"];
  gl = ["git" "log" "--oneline" "--graph" "--decorate"];
  gpl = ["git" "pull"];
  gps = ["git" "push"];
  grb = ["git" "rebase"];
  gst = ["git" "stash"];
  gstp = ["git" "stash" "pop"];

  # ============================================================
  # DOCKER
  # ============================================================

  d = ["docker"];
  dc = ["docker" "compose"];
  dcu = ["docker" "compose" "up" "-d"];
  dcd = ["docker" "compose" "down"];
  dcl = ["docker" "compose" "logs" "-f"];
  dexec = ["docker" "exec" "-it"];
  dps = ["docker" "ps"];
  dpsa = ["docker" "ps" "-a"];
  dimg = ["docker" "images"];
  dlogs = ["docker" "logs" "-f"];
  dclean = ["docker" "system" "prune" "-af"];

  # ============================================================
  # KUBERNETES
  # ============================================================

  k = ["kubectl"];
  k9 = ["k9s"];
  kgd = ["kubectl" "get" "deployments"];
  kgn = ["kubectl" "get" "nodes"];
  kgp = ["kubectl" "get" "pods"];
  kgs = ["kubectl" "get" "services"];
  kl = ["kubectl" "logs" "-f"];
  kx = ["kubectl" "exec" "-it"];

  # ============================================================
  # RUST
  # ============================================================

  cg = ["cargo"];
  cgb = ["cargo" "build"];
  cgc = ["cargo" "check"];
  cgr = ["cargo" "run"];
  cgt = ["cargo" "test"];

  # ============================================================
  # GO
  # ============================================================

  gob = ["go" "build"];
  gor = ["go" "run" "."];

  # ============================================================
  # NODE
  # ============================================================

  ni = ["npm" "install"];
  nid = ["npm" "install" "-D"];
  nb = ["npm" "run" "build"];
  ns = ["npm" "start"];
  nt = ["npm" "test"];

  pn = ["pnpm"];
  pni = ["pnpm" "install"];
  pnd = ["pnpm" "dev"];

  vite-create = ["bun" "create" "vite"];

  # ============================================================
  # PYTHON
  # ============================================================

  py = ["python3"];
  pipin = ["pip" "install"];
  pipun = ["pip" "uninstall"];

  # ============================================================
  # NIX
  # ============================================================

  nfc = ["nix" "flake" "check"];
  nfu = ["nix" "flake" "update"];
  nfs = ["nix" "search" "nixpkgs"];
  nxd = ["nix" "develop"];
  nxp = ["nix-shell" "-p"];
  nxr = ["nix" "run" "nixpkgs#"];

  nhboot = ["nh" "os" "boot" "."];
  nhclean = ["nh" "clean" "all"];
  nhos = ["nh" "os" "switch" "."];

  nob = ["sudo" "nixos-rebuild" "build" "--flake" "."];
  nos = ["sudo" "nixos-rebuild" "switch" "--flake" "."];
  # `not` is a Python keyword and cannot be used as a Xonsh command.

  ngc = ["sudo" "nix-collect-garbage"];
  ngca = ["sudo" "nix-collect-garbage" "-d"];
  ngco = ["sudo" "nix-store" "--optimise"];

  nls = ["nix-store" "--gc" "--print-dead"];
  nld = ["nix-store" "--verify" "--check-contents"];
  nlo = ["nix-store" "--optimise"];

  nhc = ["nh" "clean"];
  nhca = ["nh" "clean" "all"];

  # ============================================================
  # EDITORS
  # ============================================================

  lazyvim = ["env" "NVIM_APPNAME=lazyvim" "nvim"];
  astronvim = ["env" "NVIM_APPNAME=astronvim" "nvim"];
  nvchad = ["env" "NVIM_APPNAME=nvchad" "nvim"];
  myvim = ["env" "NVIM_APPNAME=myvim" "nvim"];

  # ============================================================
  # EMACS
  # ============================================================

  emd = ["emacs" "--daemon"];
  emc = ["emacsclient" "-c"];
  emt = ["emacsclient" "-t"];
  edoomdoctor = ["doom" "doctor"];

  # ============================================================
  # MISC
  # ============================================================

  ":q" = ["exit"];
  ":c" = ["clear"];
  ":e" = ["touch"];
  ":E" = ["myvim"];
  ":m" = ["env" "mkdir" "-pv"];

  proj = ["cd" "~/Projects"];

  ani = ["ani-cli" "--dub"];
  xcode = ["xtool"];

  google-chrome = ["chromium"];

  zypdup = ["sudo" "zypper" "dup"];
  zypup = ["sudo" "zypper" "up"];

  posting = ["posting" "--collection"];
}
