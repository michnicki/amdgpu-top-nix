{
  description = "amdgpu_top - Tool to display AMDGPU usage";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
    amdgpu-top-src = {
      url = "github:Umio-Yasuno/amdgpu_top";
      flake = false;
    };
  };

  outputs = { self, nixpkgs, flake-utils, amdgpu-top-src }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        version = "0.11.4";
      in {
        packages.default = pkgs.rustPlatform.buildRustPackage {
          pname = "amdgpu_top";
          inherit version;

          src = amdgpu-top-src;

          cargoLock = {
            lockFile = amdgpu-top-src + "/Cargo.lock";
            outputHashes = {
              "libdrm_amdgpu_sys-0.8.13" = "sha256-o1lxkGfZiDC+sSrFLv4wZPaudHNvbByU1kEPvy+zE8c=";
            };
          };

          # Use the "package" feature set which excludes git_version
          # (git_version requires .git dir at build time)
          buildFeatures = [ "libdrm_link" "tui" "gui" "json" ];
          buildNoDefaultFeatures = true;

          nativeBuildInputs = with pkgs; [
            pkg-config
            addDriverRunpath
            makeWrapper
          ];

          buildInputs = with pkgs; [
            libdrm
            wayland
            libxkbcommon
            libx11
            libxcursor
            libxi
            libxrandr
            mesa
            vulkan-loader
            libGL
          ];

          postFixup = ''
            addDriverRunpath $out/bin/amdgpu_top
            wrapProgram $out/bin/amdgpu_top \
              --prefix LD_LIBRARY_PATH : ${pkgs.lib.makeLibraryPath (with pkgs; [
                wayland
                libxkbcommon
                vulkan-loader
                libGL
              ])}
          '';

          postInstall = ''
            install -Dm644 assets/amdgpu_top.desktop \
              $out/share/applications/amdgpu_top.desktop
            install -Dm644 assets/amdgpu_top-tui.desktop \
              $out/share/applications/amdgpu_top-tui.desktop
            install -Dm644 assets/io.github.umio_yasuno.amdgpu_top.metainfo.xml \
              $out/share/metainfo/io.github.umio_yasuno.amdgpu_top.metainfo.xml
            install -Dm644 docs/amdgpu_top.1 \
              $out/share/man/man1/amdgpu_top.1
          '';

          meta = with pkgs.lib; {
            description = "Tool to display AMDGPU usage (GRBM, sensors, fdinfo, gpu_metrics)";
            homepage = "https://github.com/Umio-Yasuno/amdgpu_top";
            license = licenses.mit;
            mainProgram = "amdgpu_top";
            platforms = platforms.linux;
          };
        };

        devShells.default = pkgs.mkShell {
          inputsFrom = [ self.packages.${system}.default ];
        };
      }
    );
}
