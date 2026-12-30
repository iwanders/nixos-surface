final: prev: {

  # From https://github.com/NixOS/nixpkgs/blob/69f966b3410d0f1caf97fb6dea639cef6fa15df4/pkgs/applications/misc/iptsd/default.nix#L18
  iptsd = prev.iptsd.overrideAttrs (old: rec {

    #src = prev.fetchFromGitHub {
    #  owner = "iwanders";
    #  repo = "linux-surface-iptsd";
    #  rev = "2d49ff7673c1a797348b84f48b75b919d507a842";
    #  hash = "sha256-wtOWHwABacCubNXPFWAeqXQMwdVrbdlzBn36it9xhWo=";
    #};
    src = prev.fetchFromGitHub {
      owner = "linux-surface";
      repo = "iptsd";
      rev = "86ac2dec6080d74196cf3bf4090f3c1a53df5ccd";
      hash = "sha256-7G2PiOUqJbzoCEFMxvczNDwXj3XVNb0XBISIyeWXKMg=";
    };

    buildInputs = old.buildInputs ++ [ prev.cairomm_1_16 prev.SDL2 ];
    mesonFlags = [
      "-Dservice_manager=systemd"
      "-Dsample_config=false"
      "-Ddebug_tools=calibrate,dump,perf,plot"
      "-Db_lto=false" # plugin needed to handle lto object -> undefined reference to ...
    ];
  });
}
