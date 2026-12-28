{
  # ============================================================
  # NAVIGATION
  # ============================================================

  mkcd = ''
    if test (count $argv) -eq 0
      echo "Usage: mkcd <directory>"
      return 1
    end
    command mkdir -p -- $argv[1]; and cd -- $argv[1]
  '';

  up = ''
    set -l n 1
    if test (count $argv) -gt 0
      set n $argv[1]
    end
    for _ in (seq $n)
      cd ..; or return 1
    end
  '';

  croot = ''
    set -l root (git rev-parse --show-toplevel 2>/dev/null)
    if test -z "$root"
      echo "Not inside a Git repository"
      return 1
    end
    cd $root
  '';

  proj = ''
    cd $HOME/Projects
  '';

  cdtmp = ''
    set -l dir (mktemp -d); or return 1
    cd $dir
  '';

  # ============================================================
  # FILES
  # ============================================================

  extract = ''
    if test (count $argv) -eq 0
      echo "Usage: extract <archive>"
      return 1
    end
    if not test -f $argv[1]
      echo "File not found: $argv[1]"
      return 1
    end
    switch $argv[1]
      case '*.tar.bz2' '*.tbz2'
        tar xjf $argv[1]
      case '*.tar.gz' '*.tgz'
        tar xzf $argv[1]
      case '*.tar.xz' '*.txz'
        tar xJf $argv[1]
      case '*.tar.zst' '*.tzst'
        tar --zstd -xf $argv[1]
      case '*.tar'
        tar xf $argv[1]
      case '*.zip'
        unzip $argv[1]
      case '*.7z'
        7z x $argv[1]
      case '*.rar'
        unrar x $argv[1]
      case '*.gz'
        gunzip $argv[1]
      case '*.bz2'
        bunzip2 $argv[1]
      case '*.xz'
        unxz $argv[1]
      case '*.zst'
        unzstd $argv[1]
      case '*'
        echo "Unknown archive format: $argv[1]"
        return 1
    end
  '';

  sizeof = ''
    if test (count $argv) -eq 0
      echo "Usage: sizeof <file-or-directory>"
      return 1
    end
    command du -sh -- $argv[1]
  '';

  # ============================================================
  # GIT
  # ============================================================

  groot = ''
    git rev-parse --show-toplevel
  '';

  gclone = ''
    if test (count $argv) -eq 0
      echo "Usage: gclone <repository>"
      return 1
    end
    git clone $argv[1]; or return 1
    set -l repo (basename (string replace -r '\.git$' "" $argv[1]))
    cd $repo
  '';

  gnew = ''
    if test (count $argv) -eq 0
      echo "Usage: gnew <branch>"
      return 1
    end
    git switch -c $argv[1]
  '';

  gco = ''
    git switch $argv
  '';

  gsync = ''
    git pull --rebase
  '';

  gwip = ''
    git add -A; and git commit -m "WIP"
  '';

  gunwip = ''
    git reset --soft HEAD~1
  '';

  gundo = ''
    git reset --soft HEAD~1
  '';

  gshow = ''
    git log --graph --decorate --oneline --all
  '';

  glast = ''
    git log -1 --stat
  '';

  gdiff = ''
    git diff -- $argv
  '';

  gclean = ''
    git fetch --prune; or return 1
    git branch --merged | command grep -vE '(^\*|main|master|develop)$' | command xargs -r git branch -d
  '';

  gbranches = ''
    git branch -a
  '';

  grecent = ''
    git log --oneline --decorate --graph --all -20
  '';

  # ============================================================
  # PYTHON
  # ============================================================

  venv = ''
    if not test -d .venv
      echo "Creating .venv..."
      python3 -m venv .venv; or return 1
    end
    source .venv/bin/activate.fish
  '';

  venv-create = ''
    set -l dir .venv
    if test (count $argv) -gt 0
      set dir $argv[1]
    end
    python3 -m venv $dir
  '';

  venv-delete = ''
    set -l dir .venv
    if test (count $argv) -gt 0
      set dir $argv[1]
    end
    command rm -rf -- $dir
  '';

  # ============================================================
  # NODE / JAVASCRIPT
  # ============================================================

  ni = ''
    npm install $argv
  '';

  nid = ''
    npm install --save-dev $argv
  '';

  nr = ''
    npm run $argv
  '';

  nuke-node = ''
    command rm -rf node_modules
    if test -f package-lock.json
      command rm package-lock.json
    end
    npm install
  '';

  pn = ''
    pnpm $argv
  '';

  pni = ''
    pnpm install $argv
  '';

  pnr = ''
    pnpm run $argv
  '';

  # ============================================================
  # RUST
  # ============================================================

  cr = ''
    cargo run $argv
  '';

  cb = ''
    cargo build $argv
  '';

  cc = ''
    cargo check $argv
  '';

  ct = ''
    cargo test $argv
  '';

  cf = ''
    cargo fmt $argv
  '';

  cl = ''
    cargo clippy $argv
  '';

  # ============================================================
  # GO
  # ============================================================

  gr = ''
    go run .
  '';

  gb = ''
    go build $argv
  '';

  gt = ''
    go test ./...
  '';

  gf = ''
    gofmt -w .
  '';

  # ============================================================
  # NIX
  # ============================================================

  nix-search = ''
    nix search nixpkgs $argv
  '';

  nix-shell-p = ''
    if test (count $argv) -eq 0
      echo "Usage: nix-shell-p <package>"
      return 1
    end
    nix shell "nixpkgs#$argv[1]"
  '';

  nix-run = ''
    if test (count $argv) -eq 0
      echo "Usage: nix-run <package> [args...]"
      return 1
    end
    set -l package $argv[1]
    set -e argv[1]
    nix run "nixpkgs#$package" -- $argv
  '';

  nix-check = ''
    nix flake check --show-trace $argv
  '';

  nix-update = ''
    nix flake update $argv
  '';

  nix-build = ''
    nix build $argv
  '';

  nix-develop = ''
    nix develop $argv
  '';

  nix-clean = ''
    nix-collect-garbage -d
  '';

  nix-gc = ''
    nix store gc
  '';

  # ============================================================
  # NIXOS
  # ============================================================

  rebuild = ''
    set -l flake .
    if test (count $argv) -gt 0
      set flake $argv[1]
    end
    sudo nixos-rebuild switch --flake $flake --show-trace
  '';

  rebuild-boot = ''
    set -l flake .
    if test (count $argv) -gt 0
      set flake $argv[1]
    end
    sudo nixos-rebuild boot --flake $flake --show-trace
  '';

  rebuild-test = ''
    set -l flake .
    if test (count $argv) -gt 0
      set flake $argv[1]
    end
    sudo nixos-rebuild test --flake $flake --show-trace
  '';

  rebuild-build = ''
    set -l flake .
    if test (count $argv) -gt 0
      set flake $argv[1]
    end
    sudo nixos-rebuild build --flake $flake --show-trace
  '';

  rebuild-host = ''
    set -l host (hostname)
    if test (count $argv) -gt 0
      set host $argv[1]
    end
    sudo nixos-rebuild switch --flake ".#$host" --show-trace
  '';

  rebuild-list = ''
    nixos-rebuild list-generations
  '';

  # ============================================================
  # DOCKER
  # ============================================================

  dsh = ''
    if test (count $argv) -eq 0
      echo "Usage: dsh <container>"
      return 1
    end
    docker exec -it $argv[1] /bin/sh
  '';

  dbash = ''
    if test (count $argv) -eq 0
      echo "Usage: dbash <container>"
      return 1
    end
    docker exec -it $argv[1] /bin/bash
  '';

  dlogs = ''
    docker logs -f $argv[1]
  '';

  drestart = ''
    docker restart $argv[1]
  '';

  dstop = ''
    docker stop $argv[1]
  '';

  dclean = ''
    docker system prune -af
  '';

  dsize = ''
    docker system df
  '';

  # ============================================================
  # KUBERNETES
  # ============================================================

  kctx = ''
    kubectl config current-context
  '';

  kuse = ''
    kubectl config use-context $argv[1]
  '';

  kns = ''
    kubectl config set-context --current --namespace=$argv[1]
  '';

  klogs = ''
    kubectl logs -f $argv[1]
  '';

  kshell = ''
    kubectl exec -it $argv[1] -- /bin/sh
  '';

  krestart = ''
    kubectl rollout restart $argv
  '';

  # ============================================================
  # PROCESSES
  # ============================================================

  psg = ''
    command ps aux | command grep -i $argv[1] | command grep -v grep
  '';

  ports = ''
    ss -tulpn
  '';

  killp = ''
    if test (count $argv) -eq 0
      echo "Usage: killp <process>"
      return 1
    end
    pkill -f $argv[1]
  '';

  mem = ''
    command free -h
  '';

  cpu = ''
    btop
  '';

  # ============================================================
  # NETWORK
  # ============================================================

  myip = ''
    ip -brief address
  '';

  public-ip = ''
    curl -fsSL https://api.ipify.org
    echo
  '';

  pingg = ''
    ping -c 4 1.1.1.1
  '';

  dns = ''
    nslookup $argv[1]
  '';

  # ============================================================
  # SYSTEM
  # ============================================================

  usage = ''
    command df -h
  '';

  disk = ''
    command du -sh -- ./*
  '';

  sysinfo = ''
    command uname -a
    echo
    echo "Kernel: "(command uname -r)
    echo "Architecture: "(command uname -m)
  '';

  now = ''
    date '+%Y-%m-%d %H:%M:%S'
  '';

  # ============================================================
  # SEARCH
  # ============================================================

  ff = ''
    if command -q fd
      fd --type f $argv[1]
    else
      command find . -type f -iname "*$argv[1]*" 2>/dev/null
    end
  '';

  fdir = ''
    if command -q fd
      fd --type d $argv[1]
    else
      command find . -type d -iname "*$argv[1]*" 2>/dev/null
    end
  '';

  grepall = ''
    command grep -Rni --exclude-dir=.git $argv[1] .
  '';

  # ============================================================
  # FZF
  # ============================================================

  fcd = ''
    if not command -q fzf
      echo "fzf is not installed"
      return 1
    end
    set -l dir (command find . -type d -not -path '*/.git/*' 2>/dev/null | fzf)
    if test -n "$dir"
      cd $dir
    end
  '';

  fkill = ''
    if not command -q fzf
      echo "fzf is not installed"
      return 1
    end
    set -l pid (command ps -ef | command sed 1d | fzf | command awk '{print $2}')
    if test -n "$pid"
      kill $pid
    end
  '';

  # ============================================================
  # CLIPBOARD
  # ============================================================

  copy = ''
    if test (count $argv) -eq 0
      echo "Usage: copy <file>"
      return 1
    end
    if command -q wl-copy
      wl-copy < $argv[1]
    else if command -q xclip
      xclip -selection clipboard < $argv[1]
    else
      echo "No clipboard utility found"
      return 1
    end
  '';

  paste = ''
    if command -q wl-paste
      wl-paste
    else if command -q xclip
      xclip -selection clipboard -o
    else
      echo "No clipboard utility found"
      return 1
    end
  '';

  # ============================================================
  # EDITOR
  # ============================================================

  edit = ''
    if set -q EDITOR
      command $EDITOR $argv
    else
      vi $argv
    end
  '';

  edit-config = ''
    if set -q EDITOR
      command $EDITOR $HOME/.config
    else
      vi $HOME/.config
    end
  '';

  # ============================================================
  # USB
  # ============================================================

  usbt = ''
    sudo modprobe rndis_host; and sudo modprobe cdc_ether; and sudo modprobe usbnet
  '';

  # ============================================================
  # HTTP
  # ============================================================

  serve = ''
    set -l port 8000
    if test (count $argv) -gt 0
      set port $argv[1]
    end
    python3 -m http.server $port
  '';

  # ============================================================
  # COMMAND HELP
  # ============================================================

  h = ''
    if test (count $argv) -eq 0
      echo "Usage: h <command>"
      return 1
    end
    $argv --help 2>&1 | less
  '';

  # ============================================================
  # TIMING
  # ============================================================

  timer = ''
    set -l start (date +%s)
    $argv
    set -l code $status
    set -l finish (date +%s)
    echo "Time: "(math $finish - $start)"s"
    return $code
  '';

  # ============================================================
  # BACKUP
  # ============================================================

  backup = ''
    if test (count $argv) -eq 0
      echo "Usage: backup <file>"
      return 1
    end
    command cp -a -- $argv[1] $argv[1].bak
    echo "Backup: $argv[1].bak"
  '';
}
