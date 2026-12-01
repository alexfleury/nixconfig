{ pkgs, ... }: {
  ankama-launcher-v2 = pkgs.callPackage ./ankama_launcher_v2_appimage.nix {};
  gdstash = pkgs.callPackage ./gdstash.nix {};
  hyprshot-gui = pkgs.callPackage ./hyprshot_gui.nix {};
  search-hm-options = pkgs.callPackage ./search_hm_options.nix {};
  search-nixpkgs = pkgs.callPackage ./search_nixpkgs.nix {};
  search-nix-options = pkgs.callPackage ./search_nix_options.nix {};
  shutdownMenu = pkgs.callPackage ./shutdown_menu.nix {};
  zoom75-info = pkgs.callPackage ./zoom75_info.nix {};
}
