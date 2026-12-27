{ 
    lib, 
    clangStdenv, 
    fetchFromGitHub, 
}:

clangStdenv.mkDerivation (finalAttrs: {
    pname = "flipside-mod-manager";
    version = "1.1.1";

    src = fetchFromGitHub {
        owner = "L5050";
        repo = "Flipside-Mod-Manager";
        rev = "v${finalAttrs.version}";
        sha256 = "sha256-RkwYa3/XZhJHSPhnHTF846iWlY7lmhXw6idSgX71jg0=";
    };

    installPhase = ''
        mkdir "$out"
        mkdir "$out/bin"
        clang++ -Wall -std=c++17 -o "$out/bin/mod_manager" src/main.cpp
    '';

    meta = {
        homepage = "https://github.com/L5050/Flipside-Mod-Manager";
        description = "Flipside-Mod-Manager is a command-line tool for managing mods for Super Paper Mario.";
        platforms = lib.platforms.unix;
    };
})

# Build with `nix-build -E 'with import <nixpkgs> {}; callPackage ./default.nix {}'`
