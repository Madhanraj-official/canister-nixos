{...}: let
  HOME = "$HOME";
  lets = rec {
    inherit HOME;
    DOTNET_ROOT = "${HOME}/.dotnet";
    DOTNET_TOOLS_BIN = "${DOTNET_ROOT}/tools";
    NUGET_PACKAGES = "${HOME}/.nuget/packages";
    DOTNET_CLI_HOME = "${DOTNET_ROOT}";
    DOTNET_CLI_TELEMETRY_OPTOUT = "1";
  };

  vars = {
    DOTNET_ROOT = lets.DOTNET_ROOT;
    DOTNET_CLI_HOME = lets.DOTNET_CLI_HOME;
    DOTNET_CLI_TELEMETRY_OPTOUT = lets.DOTNET_CLI_TELEMETRY_OPTOUT;
    NUGET_PACKAGES = lets.NUGET_PACKAGES;
  };

  path = [lets.DOTNET_TOOLS_BIN lets.DOTNET_ROOT];
in {
  inherit lets vars path;
}
