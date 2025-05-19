{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  name = "python-3.13-env";

  buildInputs = [
    pkgs.fish
    pkgs.tailwindcss
    pkgs.nodejs_23
    (pkgs.python313.withPackages (ps: with ps; [
      # Add any Python packages you need here
      # For example:
      # requests
      # numpy
      # podman-compose
      uv
    ]))
  ];

  shellHook = ''
    # Set the Shell to fish
    export SHELL=${pkgs.fish}/bin/fish

    # Set Python 3.13 as the default python interpreter
    export PYTHONPATH=${pkgs.python313}/lib/python3.13/site-packages:$PYTHONPATH
    export PATH=${pkgs.python313}/bin:$PATH

    exec ${pkgs.fish}/bin/fish
    echo "Python 3.13 environment activated"
    python --version

  '';
}


