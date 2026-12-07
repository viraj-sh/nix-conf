{...}: {
  imports = [];

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."virajs-server" = {
    isNormalUser = true;
    extraGroups = ["wheel"];
  };
}
