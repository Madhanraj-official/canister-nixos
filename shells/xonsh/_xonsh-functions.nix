''
  import os
  import shlex
  import shutil
  import socket
  import subprocess
  import tempfile
  import time
  from datetime import datetime


  def _run(cmd, args=()):
      return subprocess.run([*cmd, *args]).returncode


  def _capture(cmd, args=()):
      return subprocess.run([*cmd, *args], capture_output=True, text=True)


  def _which(name):
      return shutil.which(name) is not None


  def _prepend_path(path):
      os.environ["PATH"] = path + os.pathsep + os.environ.get("PATH", "")
      try:
          from xonsh.built_ins import XSH
          current = list(XSH.env.get("PATH", []))
          if path not in current:
              XSH.env["PATH"] = [path] + current
      except Exception:
          pass


  def _alias(name):
      def register(fn):
          def call(args, stdin=None, stdout=None, stderr=None, spec=None, stack=None):
              return fn(args)
          aliases[name] = call
          return fn
      return register


  # ============================================================
  # NAVIGATION
  # ============================================================

  @_alias("mkcd")
  def _mkcd(args):
      if not args:
          print("Usage: mkcd <directory>")
          return 1
      os.makedirs(args[0], exist_ok=True)
      os.chdir(args[0])
      return 0


  @_alias("up")
  def _up(args):
      try:
          count = int(args[0]) if args else 1
      except ValueError:
          count = 1
      for _ in range(count):
          os.chdir("..")
      return 0


  @_alias("croot")
  def _croot(args):
      result = _capture(["git", "rev-parse", "--show-toplevel"])
      if result.returncode != 0:
          print("Not inside a Git repository")
          return 1
      os.chdir(result.stdout.strip())
      return 0


  @_alias("proj")
  def _proj(args):
      target = os.path.expanduser("~/Projects")
      if not os.path.isdir(target):
          print("Projects directory not found")
          return 1
      os.chdir(target)
      return 0


  @_alias("cdtmp")
  def _cdtmp(args):
      os.chdir(tempfile.mkdtemp())
      return 0


  # ============================================================
  # FILES
  # ============================================================

  @_alias("extract")
  def _extract(args):
      if not args:
          print("Usage: extract <archive>")
          return 1
      path = args[0]
      if not os.path.isfile(path):
          print("File not found: " + path)
          return 1
      if path.endswith((".tar.bz2", ".tbz2")):
          return _run(["tar", "xjf", path])
      if path.endswith((".tar.gz", ".tgz")):
          return _run(["tar", "xzf", path])
      if path.endswith((".tar.xz", ".txz")):
          return _run(["tar", "xJf", path])
      if path.endswith((".tar.zst", ".tzst")):
          return _run(["tar", "--zstd", "-xf", path])
      if path.endswith(".tar"):
          return _run(["tar", "xf", path])
      if path.endswith(".zip"):
          return _run(["unzip", path])
      if path.endswith(".7z"):
          return _run(["7z", "x", path])
      if path.endswith(".rar"):
          return _run(["unrar", "x", path])
      if path.endswith(".gz"):
          return _run(["gunzip", path])
      if path.endswith(".bz2"):
          return _run(["bunzip2", path])
      if path.endswith(".xz"):
          return _run(["unxz", path])
      if path.endswith(".zst"):
          return _run(["unzstd", path])
      print("Unknown archive format: " + path)
      return 1


  @_alias("sizeof")
  def _sizeof(args):
      if not args:
          print("Usage: sizeof <file-or-directory>")
          return 1
      return _run(["du", "-sh", "--", args[0]])


  # ============================================================
  # GIT
  # ============================================================

  @_alias("groot")
  def _groot(args):
      return _run(["git", "rev-parse", "--show-toplevel"])


  @_alias("gclone")
  def _gclone(args):
      if not args:
          print("Usage: gclone <repository>")
          return 1
      code = _run(["git", "clone", args[0]])
      if code != 0:
          return code
      repo = os.path.basename(args[0].rstrip("/"))
      if repo.endswith(".git"):
          repo = repo[:-4]
      os.chdir(repo)
      return 0


  @_alias("gnew")
  def _gnew(args):
      if not args:
          print("Usage: gnew <branch>")
          return 1
      return _run(["git", "switch", "-c", args[0]])


  @_alias("gco")
  def _gco(args):
      return _run(["git", "switch"], args)


  @_alias("gsync")
  def _gsync(args):
      return _run(["git", "pull", "--rebase"])


  @_alias("gwip")
  def _gwip(args):
      code = _run(["git", "add", "-A"])
      if code != 0:
          return code
      return _run(["git", "commit", "-m", "WIP"])


  @_alias("gunwip")
  def _gunwip(args):
      return _run(["git", "reset", "--soft", "HEAD~1"])


  @_alias("gundo")
  def _gundo(args):
      return _run(["git", "reset", "--soft", "HEAD~1"])


  @_alias("gshow")
  def _gshow(args):
      return _run(["git", "log", "--graph", "--decorate", "--oneline", "--all"])


  @_alias("glast")
  def _glast(args):
      return _run(["git", "log", "-1", "--stat"])


  @_alias("gdiff")
  def _gdiff(args):
      return _run(["git", "diff", "--"], args)


  @_alias("gclean")
  def _gclean(args):
      if _run(["git", "fetch", "--prune"]) != 0:
          return 1
      merged = _capture(["git", "branch", "--merged"])
      for line in merged.stdout.splitlines():
          branch = line.strip().lstrip("*").strip()
          if branch and branch not in ("main", "master", "develop"):
              _run(["git", "branch", "-d", branch])
      return 0


  @_alias("gbranches")
  def _gbranches(args):
      return _run(["git", "branch", "-a"])


  @_alias("grecent")
  def _grecent(args):
      return _run(["git", "log", "--oneline", "--decorate", "--graph", "--all", "-20"])


  # ============================================================
  # PYTHON
  # ============================================================

  @_alias("venv")
  def _venv(args):
      if not os.path.isdir(".venv"):
          print("Creating .venv...")
          code = _run(["python3", "-m", "venv", ".venv"])
          if code != 0:
              return code
      root = os.path.abspath(".venv")
      os.environ["VIRTUAL_ENV"] = root
      _prepend_path(os.path.join(root, "bin"))
      return 0


  @_alias("venv-create")
  def _venv_create(args):
      target = args[0] if args else ".venv"
      return _run(["python3", "-m", "venv", target])


  @_alias("venv-delete")
  def _venv_delete(args):
      target = args[0] if args else ".venv"
      return _run(["rm", "-rf", "--", target])


  # ============================================================
  # NODE / JAVASCRIPT
  # ============================================================

  @_alias("ni")
  def _ni(args):
      return _run(["npm", "install"], args)


  @_alias("nid")
  def _nid(args):
      return _run(["npm", "install", "--save-dev"], args)


  @_alias("nr")
  def _nr(args):
      return _run(["npm", "run"], args)


  @_alias("nuke-node")
  def _nuke_node(args):
      _run(["rm", "-rf", "node_modules"])
      if os.path.isfile("package-lock.json"):
          _run(["rm", "package-lock.json"])
      return _run(["npm", "install"])


  @_alias("pn")
  def _pn(args):
      return _run(["pnpm"], args)


  @_alias("pni")
  def _pni(args):
      return _run(["pnpm", "install"], args)


  @_alias("pnr")
  def _pnr(args):
      return _run(["pnpm", "run"], args)


  # ============================================================
  # RUST
  # ============================================================

  @_alias("cr")
  def _cr(args):
      return _run(["cargo", "run"], args)


  @_alias("cb")
  def _cb(args):
      return _run(["cargo", "build"], args)


  @_alias("cc")
  def _cc(args):
      return _run(["cargo", "check"], args)


  @_alias("ct")
  def _ct(args):
      return _run(["cargo", "test"], args)


  @_alias("cf")
  def _cf(args):
      return _run(["cargo", "fmt"], args)


  @_alias("cl")
  def _cl(args):
      return _run(["cargo", "clippy"], args)


  # ============================================================
  # GO
  # ============================================================

  @_alias("gr")
  def _gr(args):
      return _run(["go", "run", "."])


  @_alias("gb")
  def _gb(args):
      return _run(["go", "build"], args)


  @_alias("gt")
  def _gt(args):
      return _run(["go", "test", "./..."])


  @_alias("gf")
  def _gf(args):
      return _run(["gofmt", "-w", "."])


  # ============================================================
  # NIX
  # ============================================================

  @_alias("nix-search")
  def _nix_search(args):
      return _run(["nix", "search", "nixpkgs"], args)


  @_alias("nix-shell-p")
  def _nix_shell_p(args):
      if not args:
          print("Usage: nix-shell-p <package>")
          return 1
      return _run(["nix", "shell", "nixpkgs#" + args[0]])


  @_alias("nix-run")
  def _nix_run(args):
      if not args:
          print("Usage: nix-run <package> [args...]")
          return 1
      return _run(["nix", "run", "nixpkgs#" + args[0], "--"], args[1:])


  @_alias("nix-check")
  def _nix_check(args):
      return _run(["nix", "flake", "check", "--show-trace"], args)


  @_alias("nix-update")
  def _nix_update(args):
      return _run(["nix", "flake", "update"], args)


  @_alias("nix-build")
  def _nix_build(args):
      return _run(["nix", "build"], args)


  @_alias("nix-develop")
  def _nix_develop(args):
      return _run(["nix", "develop"], args)


  @_alias("nix-clean")
  def _nix_clean(args):
      return _run(["nix-collect-garbage", "-d"])


  @_alias("nix-gc")
  def _nix_gc(args):
      return _run(["nix", "store", "gc"])


  # ============================================================
  # NIXOS
  # ============================================================

  @_alias("rebuild")
  def _rebuild(args):
      flake = args[0] if args else "."
      return _run(["sudo", "nixos-rebuild", "switch", "--flake", flake, "--show-trace"])


  @_alias("rebuild-boot")
  def _rebuild_boot(args):
      flake = args[0] if args else "."
      return _run(["sudo", "nixos-rebuild", "boot", "--flake", flake, "--show-trace"])


  @_alias("rebuild-test")
  def _rebuild_test(args):
      flake = args[0] if args else "."
      return _run(["sudo", "nixos-rebuild", "test", "--flake", flake, "--show-trace"])


  @_alias("rebuild-build")
  def _rebuild_build(args):
      flake = args[0] if args else "."
      return _run(["sudo", "nixos-rebuild", "build", "--flake", flake, "--show-trace"])


  @_alias("rebuild-host")
  def _rebuild_host(args):
      host = args[0] if args else socket.gethostname()
      return _run(["sudo", "nixos-rebuild", "switch", "--flake", f".#{host}", "--show-trace"])


  @_alias("rebuild-list")
  def _rebuild_list(args):
      return _run(["nixos-rebuild", "list-generations"])


  # ============================================================
  # DOCKER
  # ============================================================

  @_alias("dsh")
  def _dsh(args):
      if not args:
          print("Usage: dsh <container>")
          return 1
      return _run(["docker", "exec", "-it", args[0], "/bin/sh"])


  @_alias("dbash")
  def _dbash(args):
      if not args:
          print("Usage: dbash <container>")
          return 1
      return _run(["docker", "exec", "-it", args[0], "/bin/bash"])


  @_alias("dlogs")
  def _dlogs(args):
      return _run(["docker", "logs", "-f"], args[:1])


  @_alias("drestart")
  def _drestart(args):
      return _run(["docker", "restart"], args[:1])


  @_alias("dstop")
  def _dstop(args):
      return _run(["docker", "stop"], args[:1])


  @_alias("dclean")
  def _dclean(args):
      return _run(["docker", "system", "prune", "-af"])


  @_alias("dsize")
  def _dsize(args):
      return _run(["docker", "system", "df"])


  # ============================================================
  # KUBERNETES
  # ============================================================

  @_alias("kctx")
  def _kctx(args):
      return _run(["kubectl", "config", "current-context"])


  @_alias("kuse")
  def _kuse(args):
      return _run(["kubectl", "config", "use-context"], args[:1])


  @_alias("kns")
  def _kns(args):
      return _run(["kubectl", "config", "set-context", "--current", "--namespace"], args[:1])


  @_alias("klogs")
  def _klogs(args):
      return _run(["kubectl", "logs", "-f"], args[:1])


  @_alias("kshell")
  def _kshell(args):
      return _run(["kubectl", "exec", "-it"], args[:1] + ["--", "/bin/sh"])


  @_alias("krestart")
  def _krestart(args):
      return _run(["kubectl", "rollout", "restart"], args)


  # ============================================================
  # PROCESSES
  # ============================================================

  @_alias("psg")
  def _psg(args):
      if not args:
          print("Usage: psg <process>")
          return 1
      result = _capture(["ps", "aux"])
      needle = args[0].lower()
      for line in result.stdout.splitlines():
          if needle in line.lower() and "grep" not in line:
              print(line)
      return 0


  @_alias("ports")
  def _ports(args):
      return _run(["ss", "-tulpn"])


  @_alias("killp")
  def _killp(args):
      if not args:
          print("Usage: killp <process>")
          return 1
      return _run(["pkill", "-f", args[0]])


  @_alias("mem")
  def _mem(args):
      return _run(["free", "-h"])


  @_alias("cpu")
  def _cpu(args):
      return _run(["btop"])


  # ============================================================
  # NETWORK
  # ============================================================

  @_alias("myip")
  def _myip(args):
      return _run(["ip", "-brief", "address"])


  @_alias("public-ip")
  def _public_ip(args):
      code = _run(["curl", "-fsSL", "https://api.ipify.org"])
      print()
      return code


  @_alias("pingg")
  def _pingg(args):
      return _run(["ping", "-c", "4", "1.1.1.1"])


  @_alias("dns")
  def _dns(args):
      return _run(["nslookup"], args[:1])


  # ============================================================
  # SYSTEM
  # ============================================================

  @_alias("usage")
  def _usage(args):
      return _run(["df", "-h"])


  @_alias("disk")
  def _disk(args):
      for entry in sorted(os.listdir(".")):
          _run(["du", "-sh", "--", entry])
      return 0


  @_alias("sysinfo")
  def _sysinfo(args):
      print(_capture(["uname", "-a"]).stdout.strip())
      print()
      print("Kernel: " + _capture(["uname", "-r"]).stdout.strip())
      print("Architecture: " + _capture(["uname", "-m"]).stdout.strip())
      return 0


  @_alias("now")
  def _now(args):
      print(datetime.now().strftime("%Y-%m-%d %H:%M:%S"))
      return 0


  # ============================================================
  # SEARCH
  # ============================================================

  @_alias("ff")
  def _ff(args):
      if not args:
          print("Usage: ff <pattern>")
          return 1
      if _which("fd"):
          return _run(["fd", "--type", "f", args[0]])
      needle = args[0].lower()
      for root, _, files in os.walk("."):
          for name in files:
              if needle in name.lower():
                  print(os.path.join(root, name))
      return 0


  @_alias("fdir")
  def _fdir(args):
      if not args:
          print("Usage: fdir <pattern>")
          return 1
      if _which("fd"):
          return _run(["fd", "--type", "d", args[0]])
      needle = args[0].lower()
      for root, dirs, _ in os.walk("."):
          for name in dirs:
              if needle in name.lower():
                  print(os.path.join(root, name))
      return 0


  @_alias("grepall")
  def _grepall(args):
      if not args:
          print("Usage: grepall <pattern>")
          return 1
      return _run(["grep", "-Rni", "--exclude-dir=.git", args[0], "."])


  # ============================================================
  # FZF
  # ============================================================

  @_alias("fcd")
  def _fcd(args):
      if not _which("fzf"):
          print("fzf is not installed")
          return 1
      dirs = []
      for root, _, _ in os.walk("."):
          if "/.git/" in root + "/":
              continue
          dirs.append(root)
      result = subprocess.run(["fzf"], input="\n".join(dirs), capture_output=True, text=True)
      choice = result.stdout.strip()
      if choice:
          os.chdir(choice)
      return 0


  @_alias("fkill")
  def _fkill(args):
      if not _which("fzf"):
          print("fzf is not installed")
          return 1
      result = _capture(["ps", "-ef"])
      rows = result.stdout.splitlines()[1:]
      picked = subprocess.run(["fzf"], input="\n".join(rows), capture_output=True, text=True)
      choice = picked.stdout.strip()
      if choice:
          _run(["kill", choice.split()[1]])
      return 0


  # ============================================================
  # CLIPBOARD
  # ============================================================

  @_alias("copy")
  def _copy(args):
      if not args:
          print("Usage: copy <file>")
          return 1
      if _which("wl-copy"):
          with open(args[0], "rb") as handle:
              return subprocess.run(["wl-copy"], stdin=handle).returncode
      if _which("xclip"):
          with open(args[0], "rb") as handle:
              return subprocess.run(["xclip", "-selection", "clipboard"], stdin=handle).returncode
      print("No clipboard utility found")
      return 1


  @_alias("paste")
  def _paste(args):
      if _which("wl-paste"):
          return _run(["wl-paste"])
      if _which("xclip"):
          return _run(["xclip", "-selection", "clipboard", "-o"])
      print("No clipboard utility found")
      return 1


  # ============================================================
  # EDITOR
  # ============================================================

  @_alias("edit")
  def _edit(args):
      editor = shlex.split(os.environ.get("EDITOR", "vi"))
      return _run(editor, args)


  @_alias("edit-config")
  def _edit_config(args):
      editor = shlex.split(os.environ.get("EDITOR", "vi"))
      return _run([*editor, os.path.expanduser("~/.config")])


  # ============================================================
  # USB
  # ============================================================

  @_alias("usbt")
  def _usbt(args):
      for module in ("rndis_host", "cdc_ether", "usbnet"):
          code = _run(["sudo", "modprobe", module])
          if code != 0:
              return code
      return 0


  # ============================================================
  # HTTP
  # ============================================================

  @_alias("serve")
  def _serve(args):
      port = args[0] if args else "8000"
      return _run(["python3", "-m", "http.server", port])


  # ============================================================
  # COMMAND HELP
  # ============================================================

  @_alias("h")
  def _h(args):
      if not args:
          print("Usage: h <command>")
          return 1
      result = _capture([*args, "--help"])
      text = result.stdout or result.stderr
      if text:
          return subprocess.run(["less"], input=text, text=True).returncode
      return result.returncode


  # ============================================================
  # TIMING
  # ============================================================

  @_alias("timer")
  def _timer(args):
      if not args:
          print("Usage: timer <command> [args...]")
          return 1
      start = time.monotonic()
      code = _run(args)
      print("Time: " + str(int(time.monotonic() - start)) + "s")
      return code


  # ============================================================
  # BACKUP
  # ============================================================

  @_alias("backup")
  def _backup(args):
      if not args:
          print("Usage: backup <file>")
          return 1
      code = _run(["cp", "-a", "--", args[0], args[0] + ".bak"])
      if code == 0:
          print("Backup: " + args[0] + ".bak")
      return code


  # ============================================================
  # SPECIAL ALIASES (need a callable instead of a list)
  # ============================================================

  @_alias("nosh")
  def _nosh(args):
      return _run(["sudo", "nixos-rebuild", "switch", "--flake", f".#{socket.gethostname()}"])


  @_alias("ngcdo")
  def _ngcdo(args):
      code = _run(["sudo", "nix-collect-garbage", "-d"])
      if code != 0:
          return code
      return _run(["sudo", "nix-store", "--optimise"])


  @_alias("nhco")
  def _nhco(args):
      code = _run(["nh", "clean", "all"])
      if code != 0:
          return code
      return _run(["sudo", "nix-store", "--optimise"])


  @_alias("edoomsync")
  def _edoomsync(args):
      code = _run(["doom", "sync"])
      if code != 0:
          return code
      return _run(["doom", "build"])
''
