{pkgs, ...}: {
  packages = [
    pkgs.alejandra
    pkgs.hyprland
    pkgs.lua-language-server
    pkgs.stylua
  ];

  # Für die Vorschläge in Neovim, siehe .nvim.lua
  env.HYPRLAND_STUBS = "${pkgs.hyprland}/share/hypr/stubs";

  # `devenv test`: alles formatiert, Hyprland akzeptiert jede Datei.
  # Einzeln, weil autoload.lua Fehler in Modulen nur als Meldung anzeigt.
  enterTest = ''
    alejandra --check flake.nix devenv.nix
    stylua --check .
    export HYPRLAND_ROOT="$DEVENV_ROOT"
    for file in hyprland.lua modules/*.lua; do
      out=$(Hyprland --verify-config --config "$DEVENV_ROOT/$file" 2>&1 || true)
      if ! grep -q '^config ok' <<<"$out"; then
        echo "$file:"
        echo "$out"
        exit 1
      fi
    done
  '';
}
