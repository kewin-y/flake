{
  pkgs,
  lib,
  wrapped,
  withVulkan,
  ...
}: {
  environment.systemPackages =
    lib.attrValues {
      inherit
        (pkgs)
        wget
        curl
        htop
        btop
        unzip
        killall
        pavucontrol
        fastfetch
        swayimg
        mpv
        obs-studio
        webcord
        sioyek
        inkscape
        libreoffice
        tree
        keepassxc
        melonds
        anki
        ripgrep

        photocraft

        # whatever
        dpkg
        wdisplays
        desktop-file-utils
        libnotify
        ;
      inherit
        (pkgs.kdePackages)
        kdenlive
        ;
    }
    ++ lib.attrValues wrapped
    ++ [
      (withVulkan pkgs.chromium)
      (withVulkan pkgs.obsidian)
      ((pkgs.steam.override {
        extraPkgs = pkgs:
          with pkgs; [
            nspr
            nss
            at-spi2-atk
            gtk3
            libxcomposite
          ];
      }).run-free)
    ];
}
