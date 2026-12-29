{
    self,
    moduleWithSystem,
    ...
}: {
    flake.nixosModules.extra = moduleWithSystem ({ 
      pkgs, 
      ... 
    }: {
    programs.localsend.enable = true;
    services.flatpak.enable = true;

    environment.systemPackages = with pkgs; [
      woeusb-ng
      fastfetch
      cava
      kurve
      btop
      mpv
      qalculate-qt
      gparted-full
      ddcutil
    ]; 
  });
}
