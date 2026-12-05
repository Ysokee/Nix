{ config, pkgs, ... }:

# NVIDIA RTX 50-series (Blackwell, e.g. RTX 5060 Ti).
# Enabled per machine through ./gpu.nix, which the installer writes when it detects an NVIDIA GPU.
{
  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    modesetting.enable = true;
    open = true; # Blackwell has no proprietary-module support; the open kernel module is required
    nvidiaSettings = true;
    powerManagement.enable = true; # preserve VRAM across suspend/resume
    package = config.boot.kernelPackages.nvidiaPackages.latest;
  };

  hardware.graphics.extraPackages = [ pkgs.nvidia-vaapi-driver ];

  environment.sessionVariables = {
    LIBVA_DRIVER_NAME = "nvidia";
    __GLX_VENDOR_LIBRARY_NAME = "nvidia";
    NVD_BACKEND = "direct";
  };
}
