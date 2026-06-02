# amdgpu-top-nix

Nix flake for [amdgpu_top](https://github.com/Umio-Yasuno/amdgpu_top), a tool for viewing AMDGPU usage, sensors, fdinfo, gpu metrics, and driver information.

## Package Summary

| Field | Value |
|---|---|
| Upstream | [Umio-Yasuno/amdgpu_top](https://github.com/Umio-Yasuno/amdgpu_top) |
| Packaged version | `0.11.5` |
| Main program | `amdgpu_top` |
| Supported systems | Linux |
| Flake outputs | `packages.${system}.default`, `devShells.${system}.default` |

## Requirements

- Nix with flakes enabled.
- A Linux system with AMDGPU userspace support.

## Usage

### Run without installing

```bash
nix run github:michnicki/amdgpu-top-nix
```

### Build

```bash
nix build github:michnicki/amdgpu-top-nix
```

### Install into a profile

```bash
nix profile install github:michnicki/amdgpu-top-nix
```

### Use in a NixOS or home-manager module

After adding `inputs.amdgpu-top-nix.url = "github:michnicki/amdgpu-top-nix";` to your flake, add the package to your module:

```nix
{ inputs, pkgs, ... }: {
  environment.systemPackages = [
    inputs.amdgpu-top-nix.packages.${pkgs.system}.default
  ];
}
```

For home-manager, add the same package to `home.packages`.

## Development

Enter the development shell to get the package build inputs:

```bash
nix develop github:michnicki/amdgpu-top-nix
```

## Updating

Use the update helper from the repository root:

```bash
./scripts/update-amdgpu-top.sh [--dry-run]
```

The script fetches the latest upstream release, updates `amdgpu-top-src`, resolves any Cargo git dependency hashes, verifies the build, and commits the bump. With `--dry-run`, it skips pushing.

## License

amdgpu_top is licensed under MIT. See the [upstream license](https://github.com/Umio-Yasuno/amdgpu_top/blob/main/LICENSE).
