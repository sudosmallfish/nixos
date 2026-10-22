{
  self,
  moduleWithSystem,
  ...
}: {
  flake.nixosModules.bottles = moduleWithSystem ({unstPkgs, ...}: {
    environment.systemPackages = with unstPkgs; [
      (bottles.override {
        removeWarningPopup = true;
      })
      wineWow64Packages.stable
      winetricks
      wine
      wine64
      freetype
    ];
  });
}
