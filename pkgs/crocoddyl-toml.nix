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
  version = "0.0.4";

  src = fetchFromGitHub {
    owner = "loco-3d";
    repo = "crocoddyl-toml";
    tag = "v${finalAttrs.version}";
    hash = "sha256-/DJb7Q3dem1VkGvHju4hj/dEw+XuDO8VqHTwzlebyW4=";
  };
  outputs = [
    "out"
    "dev"
  ];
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
    # absolute: the CMake config, moved to dev, then finds the schemas in out
    (lib.cmakeFeature "CMAKE_INSTALL_DATADIR" "${placeholder "out"}/share")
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
