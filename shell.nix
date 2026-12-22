{
  pkgs ? import <nixpkgs> { },
}:

pkgs.mkShell {
  packages = [
    pkgs.git
    pkgs.nixfmt
  ];

  shellHook = ''
        hooks_dir="$(git rev-parse --git-path hooks 2>/dev/null)" || {
          echo "Enter this shell from inside a Git repository."
          return 1
        }

        mkdir -p "$hooks_dir"
        hook="$hooks_dir/pre-push"

        if [ ! -e "$hook" ]; then
          cat > "$hook" <<'EOF'
    #!/bin/sh
    set -eu

    git ls-files -z -- '*.nix' |
      xargs -0 -r nixfmt

    if ! git diff --quiet HEAD --; then
      echo "Nix files were formatted. Review and commit the changes, then push again."
      exit 1
    fi
    EOF
          chmod +x "$hook"
          echo "Installed Nix formatting pre-push hook."
        else
          echo "Existing pre-push hook found; left it unchanged: $hook"
        fi
  '';
}
