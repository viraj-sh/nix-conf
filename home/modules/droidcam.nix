{pkgs, ...}: {
  home.packages = with pkgs; [
    droidcam
    android-tools
  ];
}
