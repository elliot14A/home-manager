let
  kiwi = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIMoXqx/OXS2UeSnhIuB7Ki4oYLdV6UKDx+nKYdN7hRA2 agenix@kiwi";
in
{
  "secrets/github_ed25519.age".publicKeys = [ kiwi ];
  "secrets/portkey_api_key.age".publicKeys = [ kiwi ];
}
