{...}: {
  flake.nixosModules."faceid-hw-system" = {pkgs, ...}: {
    # ================================================================
    # HOWDY — IR / RGB FACE AUTHENTICATION
    # ================================================================

    environment.systemPackages = with pkgs; [
      howdy
      linux-enable-ir-emitter
    ];

    services.howdy = {
      enable = true;

      # `required` makes face auth an additional factor, not a replacement.
      control = "required";

      settings = {
        core = {
          detection_notice = true;
          timeout_notice = true;
          no_confirmation = false;
          suppress_unknown = true;

          # Never prompt over SSH or when the lid is closed.
          abort_if_ssh = true;
          abort_if_lid_closed = true;

          # Convolutional neural network model (more accurate).
          use_cnn = true;
          workaround = "off";

          max_attempts = 3;
          timeout = 4;
        };

        video = {
          device_path = "/dev/video0";
          device_format = "v4l2";
          recording_plugin = "opencv";

          certainty = 3.5;
          timeout = 4;
          dark_threshold = 90;

          max_height = 320;
          force_mjpeg = false;
          exposure = -1;
          device_fps = -1;
          rotate = 0;
          warn_no_device = true;
        };

        snapshots = {
          save_failed = false;
          save_successful = false;
        };

        debug = {
          end_report = false;
          verbose_stamps = false;
          gtk_stdout = false;
        };
      };
    };

    # Register the PAM module, but do not wire it into login/sudo yet.
    security.pam.howdy.enable = true;
    security.pam.services.sudo.howdy.enable = false;
  };
}
