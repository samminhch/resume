{
  pkgs,
  ...
}:
{
  packages = with pkgs; [
    lazygit
    yaml-language-server
    harper

    # Fonts
    font-awesome_7
    maple-mono.NF
    (google-fonts.override { fonts = [ "Fredoka" "Comic Relief" "Comic Neue" ]; })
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
    "watch:ats".exec = "typst watch resume-ats.typ build/resume-ats.pdf";
    "watch:fancy".exec = "typst watch resume-fancy.typ build/resume-fancy.pdf";
  };
}
