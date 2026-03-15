# amdgpu-top-nix

Nix flake for [amdgpu_top](https://github.com/Umio-Yasuno/amdgpu_top) — a tool to display AMDGPU usage, including performance counters (GRBM/GRBM2), sensors, fdinfo, gpu_metrics, and driver information.

Repository: https://codeberg.org/tmichnicki/amdgpu-top-nix

## Usage

### Run without installing

```sh
nix run git+https://codeberg.org/tmichnicki/amdgpu-top-nix
```

### Install into a profile

```sh
nix profile add git+https://codeberg.org/tmichnicki/amdgpu-top-nix
```

### NixOS / home-manager

Add to your flake inputs:

```nix
inputs.amdgpu-top.url = "git+https://codeberg.org/tmichnicki/amdgpu-top-nix";
```

Then add to `environment.systemPackages` or `home.packages`:

```nix
environment.systemPackages = [ inputs.amdgpu-top.packages.${system}.default ];
```

### Development shell

```sh
nix develop git+https://codeberg.org/tmichnicki/amdgpu-top-nix
```

Enters a shell with all build dependencies available for hacking on amdgpu_top.

## Updating

To pull the latest commit from upstream:

```sh
nix flake update amdgpu-top-src
```

To update all inputs:

```sh
nix flake update
```

After updating `amdgpu-top-src`, you may need to update `version` and the `outputHashes` entry for `libdrm_amdgpu_sys` in `flake.nix` if those change upstream.

## Build details

- Source: `github:Umio-Yasuno/amdgpu_top` (pinned in `flake.lock`)
- Features: `libdrm_link`, `tui`, `gui`, `json` (the upstream `package` feature set; `git_version` is excluded as it requires a `.git` directory at build time)
- Installs: binary, desktop entries, AppStream metainfo, and man page
