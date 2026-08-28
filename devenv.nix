{
  pkgs,
  lib,
  config,
  inputs,
  ...
}:
{
  packages = with pkgs; [
    yaml-language-server

    # Fonts
    font-awesome_7
    maple-mono.NF
    (google-fonts.override { fonts = [ "Fredoka" ]; })
  ];
  languages = {
    typst = {
      enable = true;
      # You can find font paths via
      # `ls (nix eval --raw nixpkgs#<package-name>)/share/fonts`
      fontPaths = [
        "${pkgs.google-fonts}/share/fonts/truetype"
        "${pkgs.maple-mono.NF}/share/fonts/truetype"
        "${pkgs.font-awesome_7}/share/fonts/opentype"
      ];
    };
  };
  tasks = {
    "dev:preview:ats".exec = "tinymist preview resume-ats.typ";
    "dev:preview:fancy".exec = "tinymist preview resume-fancy.typ";
  };
}
