{
  fetchFromGitHub,
  python3Packages,
  git,
}:
python3Packages.buildPythonPackage rec {
  pname = "cartographer3d-plugin";
  version = "v1.10.1";

  src = fetchFromGitHub {
    owner = "Cartographer3D";
    repo = "cartographer3d-plugin";
    rev = version;
    hash = "sha256-eMtm4HWLNdjxU7jgIFJE9kPIXCymYVTxK1Bbr2+YRgw=";
  };

  pyproject = true;

  build-system = with python3Packages; [
    hatchling
    hatch-vcs
    typing-extensions
    git
  ];
  dependencies = with python3Packages; [
    numpy
    typing-extensions
    scipy
  ];
}
