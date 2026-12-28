{
  # Navigation
  ".." = "cd ..";
  "..." = "cd ../..";
  "...." = "cd ../../..";
  "....." = "cd ../../../..";

  c = "clear";
  tree = "eza --tree --icons";

  # Files
  ls = "eza --icons --group-directories-first";
  la = "eza -a --icons --group-directories-first";
  ll = "eza -la --icons --git --group-directories-first";
  lh = "eza -lh --group-directories-first";
  lt = "eza --tree --level=2 --icons";
  lg = "eza -l --git --group-directories-first";

  cp = "cp -iv";
  mv = "mv -iv";
  rm = "rm -iv";
  mkdir = "mkdir -pv";

  cat = "bat --paging=never";
  catp = "bat";
  find = "fd";
  grep = "rg";
  sed = "sd";
  df = "duf";
  du = "dust";
  top = "btop";
  htop = "btop";

  # Git
  g = "git";
  gs = "git status";
  ga = "git add";
  gaa = "git add .";
  gc = "git commit -m";
  gb = "git branch";
  gcb = "git checkout -b";
  gco = "git checkout";
  gd = "git diff";
  gl = "git log --oneline --graph --decorate";
  gpl = "git pull";
  gps = "git push";
  grb = "git rebase";
  gst = "git stash";
  gstp = "git stash pop";

  # Docker
  d = "docker";
  dc = "docker compose";
  dcu = "docker compose up -d";
  dcd = "docker compose down";
  dcl = "docker compose logs -f";
  dexec = "docker exec -it";
  dps = "docker ps";
  dpsa = "docker ps -a";
  dimg = "docker images";
  dlogs = "docker logs -f";
  dclean = "docker system prune -af";

  # Kubernetes
  k = "kubectl";
  k9 = "k9s";
  kgd = "kubectl get deployments";
  kgn = "kubectl get nodes";
  kgp = "kubectl get pods";
  kgs = "kubectl get services";
  kl = "kubectl logs -f";
  kx = "kubectl exec -it";

  # Rust
  cg = "cargo";
  cgb = "cargo build";
  cgc = "cargo check";
  cgr = "cargo run";
  cgt = "cargo test";

  # Go
  gob = "go build";
  gor = "go run .";

  # Node
  ni = "npm install";
  nid = "npm install -D";
  nb = "npm run build";
  ns = "npm start";
  nt = "npm test";

  pn = "pnpm";
  pni = "pnpm install";
  pnd = "pnpm dev";

  vite-create = "bun create vite";

  # Python
  py = "python3";
  pipin = "pip install";
  pipun = "pip uninstall";

  # Nix
  nfc = "nix flake check";
  nfu = "nix flake update";
  nfs = "nix search nixpkgs";
  nxd = "nix develop";
  nxp = "nix-shell -p";
  nxr = "nix run nixpkgs#";

  nhboot = "nh os boot .";
  nhclean = "nh clean all";
  nhos = "nh os switch .";

  nob = "sudo nixos-rebuild build --flake .";
  nos = "sudo nixos-rebuild switch --flake .";
  nosh = "sudo nixos-rebuild switch --flake .#$(hostname)";
  not = "sudo nixos-rebuild test --flake .";

  ngc = "sudo nix-collect-garbage";
  ngca = "sudo nix-collect-garbage -d";
  ngco = "sudo nix-store --optimise";
  ngcdo = "sudo nix-collect-garbage -d && sudo nix-store --optimise";

  nls = "nix-store --gc --print-dead";
  nld = "nix-store --verify --check-contents";
  nlo = "nix-store --optimise";

  nhc = "nh clean";
  nhca = "nh clean all";
  nhco = "nh clean all && sudo nix-store --optimise";

  # Editors
  lazyvim = "NVIM_APPNAME=lazyvim nvim";
  astronvim = "NVIM_APPNAME=astronvim nvim";
  nvchad = "NVIM_APPNAME=nvchad nvim";
  myvim = "NVIM_APPNAME=myvim nvim";

  # Emacs
  emd = "emacs --daemon";
  emc = "emacsclient -c";
  emt = "emacsclient -t";
  edoomsync = "doom sync && doom build";
  edoomdoctor = "doom doctor";

  # Misc
  ":q" = "exit";
  ":c" = "clear";
  ":e" = "touch";
  ":E" = "myvim";
  ":m" = "mkdir";

  proj = "cd ~/Projects";

  ani = "ani-cli --dub";
  xcode = "xtool";

  google-chrome = "chromium";

  zypdup = "sudo zypper dup";
  zypup = "sudo zypper up";

  posting = "posting --collection";
}
