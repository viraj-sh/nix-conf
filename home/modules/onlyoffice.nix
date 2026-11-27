{pkgs, ...}: {
  home.packages = with pkgs; [typst];
  programs.onlyoffice = {
    enable = true;
  };
}
