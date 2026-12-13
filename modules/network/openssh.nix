{
  flake.modules.nixos = {
    openssh = {
      services.openssh.enable = true;
    };

    # Key-only logins, no root. For headless hosts.
    openssh-hardened = {
      services.openssh.settings = {
        PasswordAuthentication = false;
        KbdInteractiveAuthentication = false;
        PermitRootLogin = "no";
      };
    };
  };
}
