{
  pkgs,
  unstable,
  ...
}: let
  unstablePkgs = unstable.legacyPackages.${pkgs.system};
  brave = pkgs.lib.getExe unstablePkgs.brave-origin;
in {
  home.packages = with pkgs; [
    appimage-run
    fontconfig
  ];
  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "text/html" = "com.brave.Origin.desktop";
      "x-scheme-handler/http" = "com.brave.Origin.desktop";
      "x-scheme-handler/https" = "com.brave.Origin.desktop";
      "x-scheme-handler/about" = "com.brave.Origin.desktop";
      "x-scheme-handler/unknown" = "com.brave.Origin.desktop";
      "inode/directory" = "pcmanfm.desktop";
      "x-scheme-handler/claude" = "claude-desktop.desktop";
    };
  };
  xdg.desktopEntries = {
    claude-desktop = {
      name = "Claude";
      exec = "claude-desktop %u";
      terminal = false;
      type = "Application";
      mimeType = ["x-scheme-handler/claude"];
      categories = ["Network"];
    };
    whatsapp_web = {
      name = "Whatsapp Web";
      comment = "Whatsapp webapp";
      exec = "${brave} --app=https://web.whatsapp.com";
      icon = "whatsapp";
      terminal = false;
      categories = [
        "Utility"
        "Application"
      ];
    };
    helium = {
      name = "Helium";
      comment = "Helium AppImage";
      exec = "${pkgs.appimage-run}/bin/appimage-run /home/virajs-desktop/nix-conf/app-images/helium-0.21.1.1-x86_64.AppImage";
      icon = "helium";
      terminal = false;
      categories = [
        "Utility"
        "Application"
      ];
    };

    sonyliv = {
      name = "Sony Liv";
      genericName = "Web App";
      comment = "Use Sony Liv like an app";
      exec = "${brave} --app=https://www.sonyliv.com/";
      icon = "sonyliv";
      terminal = false;
    };
    monkeytype = {
      name = "Monkey Type";
      genericName = "Web App";
      comment = "Use Monkey Type like an app";
      exec = "${brave} --app=https://monkeytype.com";
      icon = "monkeytype";
      terminal = false;
    };
    jupyterhub = {
      name = "Jupyter Hub";
      genericName = "Web App";
      comment = "Use Jupyter Hub like an app";
      exec = "${brave} --app=http://localhost:8000";
      icon = "jupyter";
      terminal = false;
    };
    udemy = {
      name = "Udemy";
      genericName = "Web App";
      comment = "Use Udemy like an app";
      exec = "${brave} --app=https://www.udemy.com/home/my-courses";
      icon = "udemy";
      terminal = false;
    };

    figma = {
      name = "Figma";
      genericName = "Web App";
      comment = "Use Figma like an app";
      exec = "${brave} --app=https://www.figma.com";
      icon = "figma";
      terminal = false;
    };

    typistify = {
      name = "Typistify";
      exec = "${pkgs.appimage-run}/bin/appimage-run /home/virajs-desktop/nix-conf/app-images/Typstify-v1.8.0-linux-amd64.AppImage";
      terminal = false;
    };
  };
}
