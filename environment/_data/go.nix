{...}: let
  HOME = "$HOME";
  lets = rec {
    inherit HOME;
    GOPATH = "${HOME}/go";
    GOBIN = "${GOPATH}/bin";
    GOMODCACHE = "${GOPATH}/pkg/mod";
    GOPROXY = "https://proxy.golang.org,direct";
  };

  vars = {
    GOPATH = lets.GOPATH;
    GOBIN = lets.GOBIN;
    GOMODCACHE = lets.GOMODCACHE;
    GOPROXY = lets.GOPROXY;
  };

  path = [lets.GOBIN];
in {
  inherit lets vars path;
}
