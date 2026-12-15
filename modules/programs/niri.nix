_: {
    flake.nixosModules.niri = _: {
        environment.sessionVariables.NIXOS_OZONE_WL = "1";

        programs.niri.enable = true;

        security.rtkit.enable = true;

        xdg.portal.xdgOpenUsePortal = true;
    };
}
