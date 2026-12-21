{...}: {
  imports = [
    ./hardware-configuration.nix
  ];

  networking.hostName = "rabbit";

  kevin = {
    laptop.enable = true;
    network.blocking = {
      enable = false;
    };
    gui.color-theme = "light";
    bootloader = "systemd-boot";
  };

  swapDevices = [
    {
      device = "/var/lib/swapfile";
      size = 16 * 1024; # 16 GiB
    }
  ];

  services.kanata = {
    enable = true;
    keyboards.default.config = ''
      (defsrc caps)
      (deflayer base lctl)
    '';
  };

  system.stateVersion = "25.05";
}
