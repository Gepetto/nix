{
  lib,
  stdenv,
  fetchFromGitHub,
  jrl-cmakemodules,

  cmake,
  pkg-config,
  python3,

  crocoddyl,
  eigen,
  pinocchio,
  tomlplusplus,

  doctest,
  example-robot-data,
  taplo,

  nix-update-script,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "crocoddyl-toml";
  version = "0.0.2";

  src = fetchFromGitHub {
    owner = "loco-3d";
    repo = "crocoddyl-toml";
    tag = "v${finalAttrs.version}";
    hash = "sha256-lyUj5un6tESUvAluumch2Pyt+40kNlKHf3KqzYcSVGY=";
  };

  # python3 runs the code generator at build time (standard library only).
  nativeBuildInputs = [
    cmake
    pkg-config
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

  cmakeFlags = [ (lib.cmakeBool "BUILD_TESTING" finalAttrs.doCheck) ];

  doCheck = true;

  strictDeps = true;
  __structuredAttrs = true;

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Optimal control problem descriptions in TOML for crocoddyl";
    homepage = "https://github.com/loco-3d/crocoddyl-toml";
    license = lib.licenses.bsd3;
    maintainers = with lib.maintainers; [ nim65s ];
    platforms = lib.platforms.unix;
  };
})
