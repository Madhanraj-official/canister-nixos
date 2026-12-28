{...}: {
  flake.nixosModules."branding-core-system" = {
    config,
    pkgs,
    ...
  }: let
    # ============================================================
    # CANISTER LINUX
    # Central branding definition
    #
    # Build date:
    #
    #   CANISTER_BUILD_DATE="$(date '+%Y-%b-%d')" \
    #     sudo nixos-rebuild switch --flake .#canister --impure
    #
    # ============================================================
    buildDate = let
      value = builtins.getEnv "CANISTER_BUILD_DATE";
    in
      if value != ""
      then value
      else "development";

    # ============================================================
    # Release components
    # ============================================================

    releaseYear =
      if buildDate != "development"
      then builtins.substring 0 4 buildDate
      else "dev";

    releaseMonth =
      if buildDate != "development"
      then builtins.substring 5 3 buildDate
      else "dev";

    releaseDay =
      if buildDate != "development"
      then builtins.substring 9 2 buildDate
      else "00";

    # ============================================================
    # CANISTER LINUX
    # Central branding definition
    # ============================================================

    brand = rec {
      # ----------------------------------------------------------
      # Identity
      # ----------------------------------------------------------

      name = "Canister Linux";
      shortName = "Canister";
      id = "canister";

      # ----------------------------------------------------------
      # Release
      # ----------------------------------------------------------

      version = buildDate;
      versionId = buildDate;

      majorVersion = releaseYear;
      minorVersion = releaseMonth;
      patchVersion = releaseDay;

      buildId =
        if buildDate != "development"
        then "${buildDate}-001"
        else "development-001";

      codename = "rolling";
      releaseType = "stable";

      # ----------------------------------------------------------
      # Variant
      # ----------------------------------------------------------

      variant = "Workstation";
      variantId = "workstation";

      # ----------------------------------------------------------
      # Architecture
      # ----------------------------------------------------------

      architecture =
        if pkgs.stdenv.hostPlatform.isx86_64
        then "x86_64"
        else if pkgs.stdenv.hostPlatform.isAarch64
        then "aarch64"
        else pkgs.stdenv.hostPlatform.system;

      # ----------------------------------------------------------
      # Branding
      # ----------------------------------------------------------

      logo = "canister-logo";
      ansiColor = "0;36";

      # ----------------------------------------------------------
      # URLs
      # ----------------------------------------------------------

      homeUrl = "https://canisterlinux.org/";
      docsUrl = "https://docs.canisterlinux.org/";
      supportUrl = "https://support.canisterlinux.org/";
      bugReportUrl = "https://bugs.canisterlinux.org/";
      privacyUrl = "https://canisterlinux.org/privacy/";

      packageUrl = "https://packages.canisterlinux.org/";
      repositoryUrl = "https://repo.canisterlinux.org/";

      installationUrl = "https://canisterlinux.org/install";
      upgradeUrl = "https://canisterlinux.org/upgrade";

      isoUrl = "https://downloads.canisterlinux.org/";
      gitUrl = "https://git.canisterlinux.org/";

      forumUrl = "https://forum.canisterlinux.org/";
      discordUrl = "https://discord.gg/canisterlinux";

      # ----------------------------------------------------------
      # Contact
      # ----------------------------------------------------------

      supportEmail = "support@canisterlinux.org";

      # ----------------------------------------------------------
      # Vendor
      # ----------------------------------------------------------

      vendorName = "Canister Linux Project";
      vendorUrl = homeUrl;

      # ----------------------------------------------------------
      # ISO
      # ----------------------------------------------------------

      isoLabel = "CANISTER_2026";

      # ----------------------------------------------------------
      # System extension metadata
      # ----------------------------------------------------------

      sysextLevel = "2";
      sysextScope = "system initrd";

      portablePrefixes = "portable";
    };

    # ============================================================
    # Common release metadata
    # ============================================================

    commonRelease = ''
      NAME="${brand.name}"
      VERSION="${brand.version}"
      ID="${brand.id}"
      ID_LIKE="nixos"

      VERSION_ID="${brand.versionId}"

      PRETTY_NAME="${brand.name} ${brand.version} (Rolling Edition)"

      VERSION_CODENAME="${brand.codename}"

      ANSI_COLOR="${brand.ansiColor}"

      CPE_NAME="cpe:/o:canister:linux:${brand.versionId}"

      HOME_URL="${brand.homeUrl}"
      DOCUMENTATION_URL="${brand.docsUrl}"
      SUPPORT_URL="${brand.supportUrl}"
      BUG_REPORT_URL="${brand.bugReportUrl}"
      PRIVACY_POLICY_URL="${brand.privacyUrl}"

      BUILD_ID="${brand.buildId}"

      VARIANT="${brand.variant}"
      VARIANT_ID="${brand.variantId}"

      LOGO="${brand.logo}"

      DISTRO_ID="${brand.id}"
      DISTRO_VERSION="${brand.versionId}"

      BUGTRACKER_URL="${brand.bugReportUrl}"
      PACKAGE_URL="${brand.packageUrl}"
      SUPPORT_EMAIL="${brand.supportEmail}"

      INSTALLATION_URL="${brand.installationUrl}"
      UPGRADE_URL="${brand.upgradeUrl}"

      REPOSITORY_URL="${brand.repositoryUrl}"

      ISO_URL="${brand.isoUrl}"
      GIT_REPO_URL="${brand.gitUrl}"

      FORUM_URL="${brand.forumUrl}"
      DISCORD_URL="${brand.discordUrl}"

      ARCHISO_LABEL="${brand.isoLabel}"

      RELEASE_TYPE="${brand.releaseType}"

      VENDOR_NAME="${brand.vendorName}"
      VENDOR_URL="${brand.vendorUrl}"

      DEFAULT_HOSTNAME="${config.networking.hostName}"
      ARCHITECTURE="${brand.architecture}"

      SYSEXT_LEVEL="${brand.sysextLevel}"
      SYSEXT_SCOPE="${brand.sysextScope}"

      PORTABLE_PREFIXES="${brand.portablePrefixes}"
    '';

    # ============================================================
    # /etc/os-release
    # ============================================================

    osRelease = commonRelease;

    # ============================================================
    # /etc/initrd-release
    # ============================================================

    initrdRelease = ''
      ${commonRelease}

      INITRD_RELEASE="Canister Linux Initrd"
      INITRD_ID="${brand.id}"
      INITRD_VERSION="${brand.versionId}"
      INITRD_BUILD_ID="${brand.buildId}"
    '';

    # ============================================================
    # /etc/canister-release
    # ============================================================

    canisterRelease = ''
      CANISTER_NAME="${brand.name}"
      CANISTER_ID="${brand.id}"

      CANISTER_VERSION="${brand.version}"
      CANISTER_VERSION_ID="${brand.versionId}"
      CANISTER_VERSION_CODENAME="${brand.codename}"

      CANISTER_MAJOR_VERSION="${brand.majorVersion}"
      CANISTER_MINOR_VERSION="${brand.minorVersion}"
      CANISTER_PATCH_VERSION="${brand.patchVersion}"

      CANISTER_BUILD_ID="${brand.buildId}"

      CANISTER_VARIANT="${brand.variant}"
      CANISTER_VARIANT_ID="${brand.variantId}"

      CANISTER_ARCHITECTURE="${brand.architecture}"

      CANISTER_VENDOR="${brand.vendorName}"

      CANISTER_HOME_URL="${brand.homeUrl}"
      CANISTER_DOCUMENTATION_URL="${brand.docsUrl}"
      CANISTER_SUPPORT_URL="${brand.supportUrl}"
      CANISTER_BUG_REPORT_URL="${brand.bugReportUrl}"

      CANISTER_REPOSITORY_URL="${brand.repositoryUrl}"
      CANISTER_PACKAGE_URL="${brand.packageUrl}"

      CANISTER_RELEASE_TYPE="${brand.releaseType}"
    '';

    # ============================================================
    # /etc/issue
    # ============================================================

    issue = ''
      \e[1;36mCanister Linux\e[0m
      \e[0;37m${brand.version} • ${brand.codename}\e[0m

      Host:          \e[1;37m\h\e[0m
      Kernel:        \e[1;37m\r\e[0m
      Architecture: \e[1;37m\m\e[0m

    '';

    # ============================================================
    # /etc/issue.net
    # ============================================================

    issueNet = ''
      Canister Linux
      ${brand.version} (${brand.codename})

      Authorized access only.
    '';

    # ============================================================
    # /etc/motd
    # ============================================================

    motd = ''
      ╔════════════════════════════════════════════════════════╗
      ║                                                        ║
      ║                    CANISTER LINUX                      ║
      ║                                                        ║
      ║             ${brand.version} • ${brand.codename}      ║
      ║                                                        ║
      ║          An Arch-based immutable Linux system          ║
      ║                                                        ║
      ╚════════════════════════════════════════════════════════╝

    '';

    # ============================================================
    # canister-info
    # ============================================================

    canisterInfo = pkgs.writeShellScriptBin "canister-info" ''
      set -eu

      CYAN='\033[1;36m'
      WHITE='\033[1;37m'
      RESET='\033[0m'

      echo

      printf "$CYAN"

      cat <<'EOF'
       ██████╗ █████╗ ███╗   ██╗██╗███████╗████████╗███████╗██████╗
      ██╔════╝██╔══██╗████╗  ██║██║██╔════╝╚══██╔══╝██╔════╝██╔══██╗
      ██║     ███████║██╔██╗ ██║██║███████╗   ██║   █████╗  ██████╔╝
      ██║     ██╔══██║██║╚██╗██║██║╚════██║   ██║   ██╔══╝  ██╔══██╗
      ╚██████╗██║  ██║██║ ╚████║██║███████║   ██║   ███████╗██║  ██║
       ╚═════╝╚═╝  ╚═╝╚═╝  ╚═══╝╚═╝╚══════╝   ╚═╝   ╚══════╝╚═╝  ╚═╝
      EOF

      printf "$RESET"

      echo

      printf "$WHITE"
      echo "Canister Linux"
      printf "$RESET"

      echo
      echo "Version:       ${brand.version}"
      echo "Version ID:    ${brand.versionId}"
      echo "Major:         ${brand.majorVersion}"
      echo "Minor:         ${brand.minorVersion}"
      echo "Patch:         ${brand.patchVersion}"
      echo "Build:         ${brand.buildId}"
      echo "Codename:      ${brand.codename}"
      echo "Release:       ${brand.releaseType}"
      echo "Variant:       ${brand.variant}"
      echo "Architecture:  $(uname -m)"
      echo "Kernel:        $(uname -r)"
      echo "Hostname:      $(hostname)"
      echo "NixOS Base:    ${config.system.nixos.version}"
      echo
    '';
  in {
    # ============================================================
    # NixOS generation label
    # ============================================================

    system.nixos.label = "Canister-Linux-${brand.version}-${brand.architecture}";

    # ============================================================
    # /etc/os-release
    # ============================================================

    environment.etc."os-release" = {
      text = osRelease;
      mode = "0444";
    };

    # ============================================================
    # /etc/initrd-release
    # ============================================================

    environment.etc."initrd-release" = {
      text = initrdRelease;
      mode = "0444";
    };

    # ============================================================
    # /etc/canister-release
    # ============================================================

    environment.etc."canister-release" = {
      text = canisterRelease;
      mode = "0444";
    };

    # ============================================================
    # Login banners
    # ============================================================

    environment.etc."issue" = {
      text = issue;
      mode = "0444";
    };

    environment.etc."issue.net" = {
      text = issueNet;
      mode = "0444";
    };

    # ============================================================
    # MOTD
    # ============================================================

    environment.etc."motd" = {
      text = motd;
      mode = "0444";
    };

    # ============================================================
    # Logo
    # ============================================================

    environment.etc."pixmaps/${brand.logo}.png".source =
      ../../assets/canisterlinux-logo.png;

    # ============================================================
    # Canister environment
    # ============================================================

    environment.sessionVariables = {
      CANISTER_LINUX = "1";

      CANISTER_NAME = brand.name;
      CANISTER_SHORT_NAME = brand.shortName;
      CANISTER_ID = brand.id;

      CANISTER_VERSION = brand.version;
      CANISTER_VERSION_ID = brand.versionId;

      CANISTER_MAJOR_VERSION = brand.majorVersion;
      CANISTER_MINOR_VERSION = brand.minorVersion;
      CANISTER_PATCH_VERSION = brand.patchVersion;

      CANISTER_VERSION_CODENAME = brand.codename;

      CANISTER_BUILD_ID = brand.buildId;

      CANISTER_VARIANT = brand.variant;
      CANISTER_VARIANT_ID = brand.variantId;

      CANISTER_HOSTNAME = config.networking.hostName;
      CANISTER_ARCHITECTURE = brand.architecture;

      CANISTER_HOME_URL = brand.homeUrl;
      CANISTER_DOCUMENTATION_URL = brand.docsUrl;
      CANISTER_SUPPORT_URL = brand.supportUrl;
      CANISTER_BUG_REPORT_URL = brand.bugReportUrl;

      CANISTER_REPOSITORY_URL = brand.repositoryUrl;
      CANISTER_PACKAGE_URL = brand.packageUrl;
    };

    # ============================================================
    # Canister utilities
    # ============================================================

    environment.systemPackages = [
      canisterInfo
    ];
  };
}
