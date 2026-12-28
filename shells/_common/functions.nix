{
  common = ''
    # ============================================================
    # NAVIGATION
    # ============================================================

    mkcd() {
      if [ -z "$1" ]; then
        echo "Usage: mkcd <directory>"
        return 1
      fi

      mkdir -p -- "$1" && cd -- "$1"
    }

    up() {
      local n="''${1:-1}"
      local i=0

      while [ "$i" -lt "$n" ]; do
        cd .. || return 1
        i=$((i + 1))
      done
    }

    croot() {
      local root
      root="$(git rev-parse --show-toplevel 2>/dev/null)" || {
        echo "Not inside a Git repository"
        return 1
      }

      cd "$root" || return 1
    }

    proj() {
      cd "$HOME/Projects" || return 1
    }

    cdtmp() {
      local dir
      dir="$(mktemp -d)" || return 1
      cd "$dir" || return 1
    }


    # ============================================================
    # FILES
    # ============================================================

    extract() {
      if [ -z "$1" ]; then
        echo "Usage: extract <archive>"
        return 1
      fi

      if [ ! -f "$1" ]; then
        echo "File not found: $1"
        return 1
      fi

      case "$1" in
        *.tar.bz2|*.tbz2)
          tar xjf "$1"
          ;;
        *.tar.gz|*.tgz)
          tar xzf "$1"
          ;;
        *.tar.xz|*.txz)
          tar xJf "$1"
          ;;
        *.tar.zst|*.tzst)
          tar --zstd -xf "$1"
          ;;
        *.tar)
          tar xf "$1"
          ;;
        *.zip)
          unzip "$1"
          ;;
        *.7z)
          7z x "$1"
          ;;
        *.rar)
          unrar x "$1"
          ;;
        *.gz)
          gunzip "$1"
          ;;
        *.bz2)
          bunzip2 "$1"
          ;;
        *.xz)
          unxz "$1"
          ;;
        *.zst)
          unzstd "$1"
          ;;
        *)
          echo "Unknown archive format: $1"
          return 1
          ;;
      esac
    }

    sizeof() {
      if [ -z "$1" ]; then
        echo "Usage: sizeof <file-or-directory>"
        return 1
      fi

      du -sh -- "$1"
    }


    # ============================================================
    # GIT
    # ============================================================

    groot() {
      git rev-parse --show-toplevel
    }

    gclone() {
      if [ -z "$1" ]; then
        echo "Usage: gclone <repository>"
        return 1
      fi

      git clone "$1" || return 1

      local repo
      repo="$(basename "''${1%.git}")"

      cd "$repo" || return 1
    }

    gnew() {
      if [ -z "$1" ]; then
        echo "Usage: gnew <branch>"
        return 1
      fi

      git switch -c "$1"
    }

    gco() {
      git switch "$@"
    }

    gsync() {
      git pull --rebase
    }

    gwip() {
      git add -A &&
      git commit -m "WIP"
    }

    gunwip() {
      git reset --soft HEAD~1
    }

    gundo() {
      git reset --soft HEAD~1
    }

    gshow() {
      git log \
        --graph \
        --decorate \
        --oneline \
        --all
    }

    glast() {
      git log -1 --stat
    }

    gdiff() {
      git diff -- "$@"
    }

    gclean() {
      git fetch --prune || return 1

      git branch --merged |
        grep -vE '(^\*|main|master|develop)$' |
        xargs -r git branch -d
    }

    gbranches() {
      git branch -a
    }

    grecent() {
      git log \
        --oneline \
        --decorate \
        --graph \
        --all \
        -20
    }


    # ============================================================
    # PYTHON
    # ============================================================

    venv() {
      if [ ! -d ".venv" ]; then
        echo "Creating .venv..."
        python3 -m venv .venv || return 1
      fi

      # shellcheck disable=SC1091
      . .venv/bin/activate
    }

    venv-create() {
      python3 -m venv "''${1:-.venv}"
    }

    venv-delete() {
      rm -rf -- "''${1:-.venv}"
    }


    # ============================================================
    # NODE / JAVASCRIPT
    # ============================================================

    ni() {
      npm install "$@"
    }

    nid() {
      npm install --save-dev "$@"
    }

    nr() {
      npm run "$@"
    }

    nuke-node() {
      rm -rf node_modules

      if [ -f package-lock.json ]; then
        rm package-lock.json
      fi

      npm install
    }

    pn() {
      pnpm "$@"
    }

    pni() {
      pnpm install "$@"
    }

    pnr() {
      pnpm run "$@"
    }


    # ============================================================
    # RUST
    # ============================================================

    cr() {
      cargo run "$@"
    }

    cb() {
      cargo build "$@"
    }

    cc() {
      cargo check "$@"
    }

    ct() {
      cargo test "$@"
    }

    cf() {
      cargo fmt "$@"
    }

    cl() {
      cargo clippy "$@"
    }


    # ============================================================
    # GO
    # ============================================================

    gr() {
      go run .
    }

    gb() {
      go build "$@"
    }

    gt() {
      go test ./...
    }

    gf() {
      gofmt -w .
    }


    # ============================================================
    # NIX
    # ============================================================

    nix-search() {
      nix search nixpkgs "$@"
    }

    nix-shell-p() {
      if [ -z "$1" ]; then
        echo "Usage: nix-shell-p <package>"
        return 1
      fi

      nix shell "nixpkgs#$1"
    }

    nix-run() {
      if [ -z "$1" ]; then
        echo "Usage: nix-run <package> [args...]"
        return 1
      fi

      local package="$1"
      shift

      nix run "nixpkgs#$package" -- "$@"
    }

    nix-check() {
      nix flake check --show-trace "$@"
    }

    nix-update() {
      nix flake update "$@"
    }

    nix-build() {
      nix build "$@"
    }

    nix-develop() {
      nix develop "$@"
    }

    nix-clean() {
      nix-collect-garbage -d
    }

    nix-gc() {
      nix store gc
    }


    # ============================================================
    # NIXOS
    # ============================================================

    rebuild() {
      local flake="''${1:-.}"

      sudo nixos-rebuild switch \
        --flake "$flake" \
        --show-trace
    }

    rebuild-boot() {
      local flake="''${1:-.}"

      sudo nixos-rebuild boot \
        --flake "$flake" \
        --show-trace
    }

    rebuild-test() {
      local flake="''${1:-.}"

      sudo nixos-rebuild test \
        --flake "$flake" \
        --show-trace
    }

    rebuild-build() {
      local flake="''${1:-.}"

      sudo nixos-rebuild build \
        --flake "$flake" \
        --show-trace
    }

    rebuild-host() {
      local host="''${1:-$(hostname)}"

      sudo nixos-rebuild switch \
        --flake ".#$host" \
        --show-trace
    }

    rebuild-list() {
      nixos-rebuild list-generations
    }


    # ============================================================
    # DOCKER
    # ============================================================

    dsh() {
      if [ -z "$1" ]; then
        echo "Usage: dsh <container>"
        return 1
      fi

      docker exec -it "$1" /bin/sh
    }

    dbash() {
      if [ -z "$1" ]; then
        echo "Usage: dbash <container>"
        return 1
      fi

      docker exec -it "$1" /bin/bash
    }

    dlogs() {
      docker logs -f "$1"
    }

    drestart() {
      docker restart "$1"
    }

    dstop() {
      docker stop "$1"
    }

    dclean() {
      docker system prune -af
    }

    dsize() {
      docker system df
    }


    # ============================================================
    # KUBERNETES
    # ============================================================

    kctx() {
      kubectl config current-context
    }

    kuse() {
      kubectl config use-context "$1"
    }

    kns() {
      kubectl config set-context \
        --current \
        --namespace="$1"
    }

    klogs() {
      kubectl logs -f "$1"
    }

    kshell() {
      kubectl exec -it "$1" -- /bin/sh
    }

    krestart() {
      kubectl rollout restart "$@"
    }


    # ============================================================
    # PROCESSES
    # ============================================================

    psg() {
      ps aux | grep -i "$1" | grep -v grep
    }

    ports() {
      ss -tulpn
    }

    killp() {
      if [ -z "$1" ]; then
        echo "Usage: killp <process>"
        return 1
      fi

      pkill -f "$1"
    }

    mem() {
      free -h
    }

    cpu() {
      top
    }


    # ============================================================
    # NETWORK
    # ============================================================

    myip() {
      ip -brief address
    }

    public-ip() {
      curl -fsSL https://api.ipify.org
      printf '\n'
    }

    pingg() {
      ping -c 4 1.1.1.1
    }

    dns() {
      nslookup "$1"
    }


    # ============================================================
    # SYSTEM
    # ============================================================

    usage() {
      df -h
    }

    disk() {
      du -sh -- ./*
    }

    sysinfo() {
      uname -a
      printf '\n'
      printf 'Kernel: '
      uname -r
      printf '\n'
      printf 'Architecture: '
      uname -m
      printf '\n'
    }

    now() {
      date '+%Y-%m-%d %H:%M:%S'
    }


    # ============================================================
    # SEARCH
    # ============================================================

    ff() {
      if command -v fd >/dev/null 2>&1; then
        fd --type f "$1"
      else
        find . -type f -iname "*$1*" 2>/dev/null
      fi
    }

    fdir() {
      if command -v fd >/dev/null 2>&1; then
        fd --type d "$1"
      else
        find . -type d -iname "*$1*" 2>/dev/null
      fi
    }

    grepall() {
      grep -Rni --exclude-dir=.git "$1" .
    }


    # ============================================================
    # FZF
    # ============================================================

    fcd() {
      if ! command -v fzf >/dev/null 2>&1; then
        echo "fzf is not installed"
        return 1
      fi

      local dir

      dir="$(
        find . \
          -type d \
          -not -path '*/.git/*' \
          2>/dev/null |
        fzf
      )" || return 0

      [ -n "$dir" ] && cd "$dir"
    }

    fkill() {
      if ! command -v fzf >/dev/null 2>&1; then
        echo "fzf is not installed"
        return 1
      fi

      local pid

      pid="$(
        ps -ef |
        sed 1d |
        fzf |
        awk '{print $2}'
      )" || return 0

      [ -n "$pid" ] && kill "$pid"
    }


    # ============================================================
    # CLIPBOARD
    # ============================================================

    copy() {
      if [ -z "$1" ]; then
        echo "Usage: copy <file>"
        return 1
      fi

      if command -v wl-copy >/dev/null 2>&1; then
        wl-copy < "$1"
      elif command -v xclip >/dev/null 2>&1; then
        xclip -selection clipboard < "$1"
      else
        echo "No clipboard utility found"
        return 1
      fi
    }

    paste() {
      if command -v wl-paste >/dev/null 2>&1; then
        wl-paste
      elif command -v xclip >/dev/null 2>&1; then
        xclip -selection clipboard -o
      else
        echo "No clipboard utility found"
        return 1
      fi
    }


    # ============================================================
    # EDITOR
    # ============================================================

    edit() {
      "''${EDITOR:-vi}" "$@"
    }

    edit-config() {
      "''${EDITOR:-vi}" "$HOME/.config"
    }


    # ============================================================
    # USB
    # ============================================================

    usbt() {
      sudo modprobe rndis_host &&
      sudo modprobe cdc_ether &&
      sudo modprobe usbnet
    }


    # ============================================================
    # HTTP
    # ============================================================

    serve() {
      local port="''${1:-8000}"

      python3 -m http.server "$port"
    }


    # ============================================================
    # COMMAND HELP
    # ============================================================

    h() {
      if [ -z "$1" ]; then
        echo "Usage: h <command>"
        return 1
      fi

      "$@" --help 2>&1 | less
    }


    # ============================================================
    # TIMING
    # ============================================================

    timer() {
      local start
      local end

      start=$(date +%s)

      "$@"
      local status=$?

      end=$(date +%s)

      echo "Time: $((end - start))s"

      return "$status"
    }


    # ============================================================
    # BACKUP
    # ============================================================

    backup() {
      if [ -z "$1" ]; then
        echo "Usage: backup <file>"
        return 1
      fi

      cp -a -- "$1" "$1.bak"
      echo "Backup: $1.bak"
    }
  '';

  # Shell-specific functions
  bash = ''
    # Bash-specific functions can go here.
  '';

  zsh = ''
    # Zsh-specific functions can go here.
  '';
}
