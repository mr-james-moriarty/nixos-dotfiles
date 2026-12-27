{ inputs, ... }:

{
  git-hooks.hooks = {
    nixfmt.enable = true;
  };
}
