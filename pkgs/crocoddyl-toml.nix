{
  lib,
  stdenv,
  fetchFromGitHub,
  jrl-cmakemodules,

  cmake,
  python3,

  crocoddyl,
  eigen,
  pinocchio,
  tomlplusplus,

  doctest,
  example-robot-data,
  taplo,

  nix-update-script,
  testers,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "crocoddyl-toml";
  version = "0.0.3";

  src = fetchFromGitHub {
    owner = "loco-3d";
    repo = "crocoddyl-toml";
    tag = "v${finalAttrs.version}";
    hash = "sha256-LR5UMOTa8MiH1NCDv8pB610O2WR6q5njZlSTht6k7RA=";
  };
  outputs = [
    "out"
    "dev"
  ];
  # The CMake config finds the schemas relative to itself, and it moves to
  # dev: the schemas follow (downstream code generation reads them, the
  # library does not).
  postInstall = ''
    moveToOutput share/crocoddyl-toml "''${!outputDev}"
  '';
  # python3 runs the code generator at build time (standard library only).
  nativeBuildInputs = [
    cmake
    python3
  ];

  buildInputs = [ jrl-cmakemodules ];

  propagatedBuildInputs = [
    crocoddyl
    eigen
    pinocchio
    tomlplusplus
  ];

  checkInputs = [
    doctest
    example-robot-data
  ];

  # Checks the test files against the generated editor schema.
  nativeCheckInputs = [ taplo ];

  cmakeFlags = [
    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
    (lib.cmakeBool "BUILD_TESTING" finalAttrs.doCheck)
  ];

  doCheck = true;

  strictDeps = true;
  __structuredAttrs = true;

  passthru = {
    updateScript = nix-update-script { };
    tests = {
      cmake-config = testers.hasCmakeConfigModules {
        package = finalAttrs.finalPackage;
      };
    };
  };

  meta = {
    description = "Optimal control problem descriptions in TOML for crocoddyl";
    homepage = "https://github.com/loco-3d/crocoddyl-toml";
    license = lib.licenses.bsd3;
    cmakeConfigModules = [ "crocoddyl-toml" ];
    maintainers = with lib.maintainers; [ nim65s ];
    platforms = lib.platforms.unix;
  };
})
