# NixOS Configuration

My NixOS and Home Manager configuration, built with [Yen](https://github.com/vic/yen).

## Structure

```text
.
├── flake.nix
├── flake.lock
└── modules
    └── fleet.nix   # schema, defaults, user, host, and standalone home
```

- `modules/fleet.nix` defines the shared host/user defaults, the `lucas` user, and the `astra` host with its standalone home.
- `flake.nix` wires up `nixpkgs`, `home-manager`, `yen`, and `yen-std`.

## Usage

Update inputs:

```sh
nix flake update
```

Check for Yen evaluation errors:

```sh
nix eval .#yen.errors
```

Switch the NixOS host:

```sh
sudo nixos-rebuild switch --flake .#astra
```

Switch the standalone Home Manager profile:

```sh
nh home switch .#astra
```
