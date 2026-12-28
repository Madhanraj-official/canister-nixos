{
  "mkcd" = ''
    def --env mkcd [dir: string] {
      ^mkdir -p -- $dir
      cd -- $dir
    }
  '';
  "up" = ''
    def --env up [n?: int] {
      let count = ($n | default 1)
      if $count > 0 {
        for _ in 0..<$count {
          cd ..
        }
      }
    }
  '';
  "croot" = ''
    def --env croot [] {
      let root = (git rev-parse --show-toplevel | complete)
      if $root.exit_code != 0 {
        print "Not inside a Git repository"
        return
      }
      cd ($root.stdout | str trim)
    }
  '';
  "proj" = ''
    def --env proj [] {
      cd ~/Projects
    }
  '';
  "cdtmp" = ''
    def --env cdtmp [] {
      let dir = (^mktemp -d)
      cd $dir
    }
  '';
  "extract" = ''
    def extract [file: string] {
      if not ($file | path exists) {
        print $"File not found: ($file)"
        return
      }
      if $file =~ '\.tar\.bz2$' or $file =~ '\.tbz2$' {
        ^tar xjf $file
      } else if $file =~ '\.tar\.gz$' or $file =~ '\.tgz$' {
        ^tar xzf $file
      } else if $file =~ '\.tar\.xz$' or $file =~ '\.txz$' {
        ^tar xJf $file
      } else if $file =~ '\.tar\.zst$' or $file =~ '\.tzst$' {
        ^tar --zstd -xf $file
      } else if $file =~ '\.tar$' {
        ^tar xf $file
      } else if $file =~ '\.zip$' {
        ^unzip $file
      } else if $file =~ '\.7z$' {
        ^7z x $file
      } else if $file =~ '\.rar$' {
        ^unrar x $file
      } else if $file =~ '\.gz$' {
        ^gunzip $file
      } else if $file =~ '\.bz2$' {
        ^bunzip2 $file
      } else if $file =~ '\.xz$' {
        ^unxz $file
      } else if $file =~ '\.zst$' {
        ^unzstd $file
      } else {
        print $"Unknown archive format: ($file)"
      }
    }
  '';
  "sizeof" = ''
    def sizeof [path: string] {
      ^du -sh -- $path
    }
  '';
  "groot" = ''
    def groot [] {
      git rev-parse --show-toplevel
    }
  '';
  "gclone" = ''
    def --env gclone [url: string] {
      git clone $url
      let repo = ($url | path basename | str replace -r '\.git$' "")
      cd $repo
    }
  '';
  "gnew" = ''
    def gnew [branch: string] {
      git switch -c $branch
    }
  '';
  "gco" = ''
    def gco [...args: string] {
      git switch ...$args
    }
  '';
  "gsync" = ''
    def gsync [] {
      git pull --rebase
    }
  '';
  "gwip" = ''
    def gwip [] {
      git add -A
      git commit -m "WIP"
    }
  '';
  "gunwip" = ''
    def gunwip [] {
      git reset --soft HEAD~1
    }
  '';
  "gundo" = ''
    def gundo [] {
      git reset --soft HEAD~1
    }
  '';
  "gshow" = ''
    def gshow [] {
      git log --graph --decorate --oneline --all
    }
  '';
  "glast" = ''
    def glast [] {
      git log -1 --stat
    }
  '';
  "gdiff" = ''
    def gdiff [...args: string] {
      git diff -- ...$args
    }
  '';
  "gclean" = ''
    def gclean [] {
      git fetch --prune
      git branch --merged | ^grep -vE '(^\*|main|master|develop)$' | ^xargs -r git branch -d
    }
  '';
  "gbranches" = ''
    def gbranches [] {
      git branch -a
    }
  '';
  "grecent" = ''
    def grecent [] {
      git log --oneline --decorate --graph --all -20
    }
  '';
  "venv" = ''
    def --env venv [] {
      if not (".venv" | path exists) {
        print "Creating .venv..."
        python3 -m venv .venv
      }
      $env.VIRTUAL_ENV = ($env.PWD | path join ".venv")
      $env.PATH = ($env.PATH | prepend ($env.VIRTUAL_ENV | path join "bin"))
    }
  '';
  "venv-create" = ''
    def venv-create [dir?: string] {
      let target = ($dir | default ".venv")
      python3 -m venv $target
    }
  '';
  "venv-delete" = ''
    def venv-delete [dir?: string] {
      let target = ($dir | default ".venv")
      ^rm -rf -- $target
    }
  '';
  "ni" = ''
    def ni [...args: string] {
      npm install ...$args
    }
  '';
  "nid" = ''
    def nid [...args: string] {
      npm install --save-dev ...$args
    }
  '';
  "nr" = ''
    def nr [...args: string] {
      npm run ...$args
    }
  '';
  "nuke-node" = ''
    def nuke-node [] {
      ^rm -rf node_modules
      if ("package-lock.json" | path exists) {
        ^rm package-lock.json
      }
      npm install
    }
  '';
  "pn" = ''
    def pn [...args: string] {
      pnpm ...$args
    }
  '';
  "pni" = ''
    def pni [...args: string] {
      pnpm install ...$args
    }
  '';
  "pnr" = ''
    def pnr [...args: string] {
      pnpm run ...$args
    }
  '';
  "cr" = ''
    def cr [...args: string] {
      cargo run ...$args
    }
  '';
  "cb" = ''
    def cb [...args: string] {
      cargo build ...$args
    }
  '';
  "cc" = ''
    def cc [...args: string] {
      cargo check ...$args
    }
  '';
  "ct" = ''
    def ct [...args: string] {
      cargo test ...$args
    }
  '';
  "cf" = ''
    def cf [...args: string] {
      cargo fmt ...$args
    }
  '';
  "cl" = ''
    def cl [...args: string] {
      cargo clippy ...$args
    }
  '';
  "gr" = ''
    def gr [] {
      go run .
    }
  '';
  "gb" = ''
    def gb [...args: string] {
      go build ...$args
    }
  '';
  "gt" = ''
    def gt [] {
      go test ./...
    }
  '';
  "gf" = ''
    def gf [] {
      gofmt -w .
    }
  '';
  "nix-search" = ''
    def nix-search [...args: string] {
      nix search nixpkgs ...$args
    }
  '';
  "nix-shell-p" = ''
    def nix-shell-p [package: string] {
      nix shell $"nixpkgs#($package)"
    }
  '';
  "nix-run" = ''
    def nix-run [package: string ...args: string] {
      nix run $"nixpkgs#($package)" -- ...$args
    }
  '';
  "nix-check" = ''
    def nix-check [...args: string] {
      nix flake check --show-trace ...$args
    }
  '';
  "nix-update" = ''
    def nix-update [...args: string] {
      nix flake update ...$args
    }
  '';
  "nix-build" = ''
    def nix-build [...args: string] {
      nix build ...$args
    }
  '';
  "nix-develop" = ''
    def nix-develop [...args: string] {
      nix develop ...$args
    }
  '';
  "nix-clean" = ''
    def nix-clean [] {
      nix-collect-garbage -d
    }
  '';
  "nix-gc" = ''
    def nix-gc [] {
      nix store gc
    }
  '';
  "rebuild" = ''
    def rebuild [flake?: string] {
      let target = ($flake | default ".")
      sudo nixos-rebuild switch --flake $target --show-trace
    }
  '';
  "rebuild-boot" = ''
    def rebuild-boot [flake?: string] {
      let target = ($flake | default ".")
      sudo nixos-rebuild boot --flake $target --show-trace
    }
  '';
  "rebuild-test" = ''
    def rebuild-test [flake?: string] {
      let target = ($flake | default ".")
      sudo nixos-rebuild test --flake $target --show-trace
    }
  '';
  "rebuild-build" = ''
    def rebuild-build [flake?: string] {
      let target = ($flake | default ".")
      sudo nixos-rebuild build --flake $target --show-trace
    }
  '';
  "rebuild-host" = ''
    def rebuild-host [host?: string] {
      let target = ($host | default (^hostname))
      sudo nixos-rebuild switch --flake $".#($target)" --show-trace
    }
  '';
  "rebuild-list" = ''
    def rebuild-list [] {
      nixos-rebuild list-generations
    }
  '';
  "dsh" = ''
    def dsh [container: string] {
      docker exec -it $container /bin/sh
    }
  '';
  "dbash" = ''
    def dbash [container: string] {
      docker exec -it $container /bin/bash
    }
  '';
  "dlogs" = ''
    def dlogs [container: string] {
      docker logs -f $container
    }
  '';
  "drestart" = ''
    def drestart [container: string] {
      docker restart $container
    }
  '';
  "dstop" = ''
    def dstop [container: string] {
      docker stop $container
    }
  '';
  "dclean" = ''
    def dclean [] {
      docker system prune -af
    }
  '';
  "dsize" = ''
    def dsize [] {
      docker system df
    }
  '';
  "kctx" = ''
    def kctx [] {
      kubectl config current-context
    }
  '';
  "kuse" = ''
    def kuse [context: string] {
      kubectl config use-context $context
    }
  '';
  "kns" = ''
    def kns [namespace: string] {
      kubectl config set-context --current --namespace $namespace
    }
  '';
  "klogs" = ''
    def klogs [pod: string] {
      kubectl logs -f $pod
    }
  '';
  "kshell" = ''
    def kshell [pod: string] {
      kubectl exec -it $pod -- /bin/sh
    }
  '';
  "krestart" = ''
    def krestart [...args: string] {
      kubectl rollout restart ...$args
    }
  '';
  "psg" = ''
    def psg [query: string] {
      ^ps aux | ^grep -i $query | ^grep -v grep
    }
  '';
  "ports" = ''
    def ports [] {
      ss -tulpn
    }
  '';
  "killp" = ''
    def killp [process: string] {
      pkill -f $process
    }
  '';
  "mem" = ''
    def mem [] {
      ^free -h
    }
  '';
  "cpu" = ''
    def cpu [] {
      btop
    }
  '';
  "myip" = ''
    def myip [] {
      ip -brief address
    }
  '';
  "public-ip" = ''
    def public-ip [] {
      curl -fsSL https://api.ipify.org
    }
  '';
  "pingg" = ''
    def pingg [] {
      ping -c 4 1.1.1.1
    }
  '';
  "dns" = ''
    def dns [host: string] {
      nslookup $host
    }
  '';
  "usage" = ''
    def usage [] {
      ^df -h
    }
  '';
  "disk" = ''
    def disk [] {
      glob * | each { |path| ^du -sh -- $path }
    }
  '';
  "sysinfo" = ''
    def sysinfo [] {
      ^uname -a
      print ""
      print $"Kernel: (^uname -r)"
      print $"Architecture: (^uname -m)"
    }
  '';
  "now" = ''
    def now [] {
      date now | format date "%Y-%m-%d %H:%M:%S"
    }
  '';
  "ff" = ''
    def ff [pattern: string] {
      if (which fd | is-empty) {
        ^find . -type f -iname $"*($pattern)*" err> /dev/null
      } else {
        fd --type f $pattern
      }
    }
  '';
  "fdir" = ''
    def fdir [pattern: string] {
      if (which fd | is-empty) {
        ^find . -type d -iname $"*($pattern)*" err> /dev/null
      } else {
        fd --type d $pattern
      }
    }
  '';
  "grepall" = ''
    def grepall [pattern: string] {
      ^grep -Rni --exclude-dir=.git $pattern .
    }
  '';
  "fcd" = ''
    def --env fcd [] {
      if (which fzf | is-empty) {
        print "fzf is not installed"
        return
      }
      let dir = (^find . -type d -not -path '*/.git/*' err> /dev/null | fzf)
      if not ($dir | is-empty) {
        cd $dir
      }
    }
  '';
  "fkill" = ''
    def fkill [] {
      if (which fzf | is-empty) {
        print "fzf is not installed"
        return
      }
      let pid = (^ps -ef | ^sed 1d | fzf | ^awk '{print $2}')
      if not ($pid | is-empty) {
        kill $pid
      }
    }
  '';
  "copy" = ''
    def copy [file: string] {
      if not (which wl-copy | is-empty) {
        open --raw $file | ^wl-copy
      } else if not (which xclip | is-empty) {
        open --raw $file | ^xclip -selection clipboard
      } else {
        print "No clipboard utility found"
      }
    }
  '';
  "paste" = ''
    def paste [] {
      if not (which wl-paste | is-empty) {
        ^wl-paste
      } else if not (which xclip | is-empty) {
        ^xclip -selection clipboard -o
      } else {
        print "No clipboard utility found"
      }
    }
  '';
  "edit" = ''
    def edit [...args: string] {
      let editor = ($env.EDITOR? | default "vi")
      run-external $editor ...$args
    }
  '';
  "edit-config" = ''
    def edit-config [] {
      let editor = ($env.EDITOR? | default "vi")
      run-external $editor $"($env.HOME)/.config"
    }
  '';
  "usbt" = ''
    def usbt [] {
      sudo modprobe rndis_host
      sudo modprobe cdc_ether
      sudo modprobe usbnet
    }
  '';
  "serve" = ''
    def serve [port?: int] {
      let value = ($port | default 8000)
      python3 -m http.server $value
    }
  '';
  "h" = ''
    def h [...args: string] {
      if ($args | is-empty) {
        print "Usage: h <command>"
        return
      }
      let cmd = ($args | first)
      let rest = ($args | skip 1)
      run-external $cmd ...$rest '--help' | ^less
    }
  '';
  "timer" = ''
    def timer [...args: string] {
      let start = (date now)
      run-external ...$args
      let secs = (((date now) - $start) / 1sec | math round)
      print $"Time: ($secs)s"
    }
  '';
  "backup" = ''
    def backup [file: string] {
      ^cp -a -- $file $"($file).bak"
      print $"Backup: ($file).bak"
    }
  '';
  "nxr" = ''
    def nxr [package: string ...args: string] {
      nix run $"nixpkgs#($package)" -- ...$args
    }
  '';
  "nosh" = ''
    def nosh [] {
      sudo nixos-rebuild switch --flake $".#(^hostname)"
    }
  '';
  "ngcdo" = ''
    def ngcdo [] {
      sudo nix-collect-garbage -d
      sudo nix-store --optimise
    }
  '';
  "nhco" = ''
    def nhco [] {
      nh clean all
      sudo nix-store --optimise
    }
  '';
  "edoomsync" = ''
    def edoomsync [] {
      doom sync
      doom build
    }
  '';
  "lazyvim" = ''
    def lazyvim [...args: string] {
      with-env { NVIM_APPNAME: "lazyvim" } { ^nvim ...$args }
    }
  '';
  "astronvim" = ''
    def astronvim [...args: string] {
      with-env { NVIM_APPNAME: "astronvim" } { ^nvim ...$args }
    }
  '';
  "nvchad" = ''
    def nvchad [...args: string] {
      with-env { NVIM_APPNAME: "nvchad" } { ^nvim ...$args }
    }
  '';
  "myvim" = ''
    def myvim [...args: string] {
      with-env { NVIM_APPNAME: "myvim" } { ^nvim ...$args }
    }
  '';
}
