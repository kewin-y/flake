# Run a Chromium/Electron app with ANGLE on Vulkan.
#
# On Polaris (gfx8) + Wayland, Chromium's default ANGLE-on-GL path crashes the
# GPU process during GBM buffer allocation, so it silently falls back to
# software rendering (nixpkgs#466850, nixpkgs#458132). ANGLE on Vulkan avoids it.
#
# Usage: withVulkan pkgs.chromium
# Only the package's mainProgram is wrapped; other binaries are left alone.
{
  pkgs,
  lib,
}: pkg: let
  exe = pkg.meta.mainProgram or (lib.getName pkg);
in
  pkgs.symlinkJoin {
    name = "${lib.getName pkg}-vulkan";
    paths = [pkg];
    nativeBuildInputs = [pkgs.makeWrapper];
    # The XDG_DATA_DIRS suffix lets bundled Vulkan loaders (e.g. Helium's)
    # find the NixOS drivers in /run/opengl-driver.
    postBuild = ''
      wrapProgram $out/bin/${exe} \
        --suffix XDG_DATA_DIRS : /run/opengl-driver/share \
        --add-flags "--use-angle=vulkan --enable-features=Vulkan,VulkanFromANGLE,DefaultANGLEVulkan"
    '';
    meta.mainProgram = exe;
  }
