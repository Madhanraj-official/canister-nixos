{...}: let
  HOME = "$HOME";
  XDG_CONFIG_HOME = "${HOME}/.config";
  lets = rec {
    inherit HOME XDG_CONFIG_HOME;
    AWS_USER_HOME = "${HOME}/.aws";
    AWS_USER_BIN = "${AWS_USER_HOME}/bin";
    GCP_USER_HOME = "${XDG_CONFIG_HOME}/gcloud";
    GCP_USER_BIN = "${GCP_USER_HOME}/bin";
    KUBE_HOME = "${HOME}/.kube";
    KUBE_BIN = "${KUBE_HOME}/bin";
    TERRAFORM_HOME = "${HOME}/.terraform.d";
    TERRAFORM_BIN = "${TERRAFORM_HOME}/bin";
    TOFU_HOME = "${HOME}/.tofu";
    TOFU_BIN = "${TOFU_HOME}/bin";
    TF_PLUGIN_CACHE_DIR = "${TERRAFORM_HOME}/plugin-cache";
    TF_CLI_CONFIG_FILE = "${TERRAFORM_HOME}/.terraformrc";
    AWS_CONFIG_FILE = "${AWS_USER_HOME}/config";
    AWS_SHARED_CREDENTIALS_FILE = "${AWS_USER_HOME}/credentials";
    CLOUDSDK_CONFIG = "${GCP_USER_HOME}";
    KUBECONFIG = "${KUBE_HOME}/config";
  };

  vars = {
    AWS_CONFIG_FILE = lets.AWS_CONFIG_FILE;
    AWS_SHARED_CREDENTIALS_FILE = lets.AWS_SHARED_CREDENTIALS_FILE;
    CLOUDSDK_CONFIG = lets.CLOUDSDK_CONFIG;
    KUBECONFIG = lets.KUBECONFIG;
    TF_PLUGIN_CACHE_DIR = lets.TF_PLUGIN_CACHE_DIR;
    TF_CLI_CONFIG_FILE = lets.TF_CLI_CONFIG_FILE;
  };

  path = [lets.AWS_USER_BIN lets.GCP_USER_BIN lets.KUBE_BIN lets.TERRAFORM_BIN lets.TOFU_BIN];
in {
  inherit lets vars path;
}
