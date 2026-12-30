# Add the eye of gnome plugins, for https://wiki.gnome.org/Apps(2f)EyeOfGnome(2f)Plugins.html
# Mostly for the slideshow shuffle; https://help.gnome.org/users/eog/stable/plugin-slideshow-shuffle.html.en
# EOG build; https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/desktops/gnome/core/eog/default.nix
final: prev: {

  # git clone https://gitlab.gnome.org/GNOME/eog-plugins.git
  gnome-eog-plugins = prev.stdenv.mkDerivation rec {
    pname = "eog-plugins";
    version = "44.1";

    outputs = [ "out" "dev" ];

    src = prev.fetchFromGitHub {
      owner = "GNOME";
      repo = "eog-plugins";
      rev = "fbd43a175c4d67c8d8fd11c6f81608cb409b612e"; # head as of 2026-12-30
      hash = "sha256-YgwaxQwks1PrPAd+iSEUf4WomCU8YDouUGYj9klR/4Q=";
    };

    nativeBuildInputs = with prev; [
      eog
      python3
      glib
      gtk3 
      meson
      ninja
      pkg-config
      libchamplain_libsoup3
      #libgdata # as been removed due to being archived upstream. Hope it's no longer a dep...
      libpeas
      libhandy
      libexif
      makeWrapper
    ];

    buildInputs = with prev; [python3 glib libpeas gtk3];

    mesonFlags = [];

    postInstall = ''
      makeWrapper ${prev.eog}/bin/eog $out/bin/eog \
        --prefix XDG_DATA_DIRS : $out/lib \
        --prefix PYTHONPATH :  ${prev.python3.pkgs.makePythonPath [ prev.python3Packages.pygobject3 ]} 
    '';
  };

  # Very ugly injection of the plugins into eog... this results in two eogs existing, the first to
  # build the plugins, the second one to use them... but that's light and this is easy and still results
  # in desktop integration and the like.
  eog-with-plugins = prev.eog.overrideAttrs(old: {
    postInstall = old.postInstall + ''
        wrapProgram $out/bin/eog \
          --prefix XDG_DATA_DIRS : ${final.gnome-eog-plugins}/lib \
          --prefix PYTHONPATH :  ${prev.python3.pkgs.makePythonPath [ prev.python3Packages.pygobject3 ]} 
    '';
  });
}
