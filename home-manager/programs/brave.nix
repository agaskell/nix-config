{ config, pkgs, lib, ... }:

{
  # Brave itself is no longer managed by Nix (removed from nixpkgs on
  # darwin, 2026-11). Install the official app from brave.com; it updates
  # itself. This file only provides the default-browser helper, which
  # targets the bundle ID and so works with the official app.
  home.packages = with pkgs; [
    # Helper to register Brave as the macOS default browser.
    # Run `set-brave-default` after first build (and after macOS prompts
    # asking to confirm the change). `duti` is provided by
    # set-default-terminal.nix.
    #
    # Alternative: add a home.activation step to run this automatically
    # on every rebuild. Not done here because activation would re-clobber
    # the user's manual choice every switch.
    (writeScriptBin "set-brave-default" ''
      #!${stdenv.shell}

      if ! command -v duti &> /dev/null; then
        echo "duti not found. Make sure set-default-terminal.nix is imported."
        exit 1
      fi

      duti -s com.brave.Browser http
      duti -s com.brave.Browser https
      duti -s com.brave.Browser .html all
      duti -s com.brave.Browser .htm  all
      echo "Brave set as default browser (http/https/.html/.htm)"
    '')
  ];
}
