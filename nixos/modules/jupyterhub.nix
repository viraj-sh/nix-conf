{ pkgs, ... }: {
  services.jupyterhub = {
    enable = true;
    extraConfig = ''
      c.JupyterHub.port = 9999
      c.Authenticator.allowed_users = { "virajs-server"}
      c.Spawner.notebook_dir = "/home/virajs-desktop/git-repo/pynb"
    '';
    jupyterlabEnv = pkgs.python3.withPackages (
      ps: with ps; [
        jupyterhub
        jupyterlab
        jupyterlab-lsp
      ]
    );
  };
}
