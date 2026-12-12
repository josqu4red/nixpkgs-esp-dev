# Versions based on
# https://dl.espressif.com/dl/esp-idf/espidf.constraints.v6.1.txt
# on 2026-12-12.
#
# Versions found with ./update-python-packages.sh v6.1.1
{
  fetchPypi,
  fetchurl,
  pythonPackages,
}:
with pythonPackages;
let
  # Most ESP-IDF tools ship pure Python wheels.
  wheel =
    pname: version: hash: dependencies:
    buildPythonPackage {
      inherit pname version dependencies;
      format = "wheel";
      src = fetchPypi {
        inherit version hash;
        pname = builtins.replaceStrings [ "-" ] [ "_" ] pname;
        format = "wheel";
        dist = "py3";
        python = "py3";
      };
    };
in
rec {
  esp-pylib = wheel "esp-pylib" "1.2.1" "sha256-+wUBdnYgDjjcGCATyZTmLZCI03cIHIhWLhSi9aquZFY=" [
    rich
    rich-click
    click
    pyserial
    websockets
  ];

  idf-component-manager =
    wheel "idf-component-manager" "3.1.3" "sha256-mZsQ5RiJXvh7lZrWTzq9zkExo8/sLoIMfsbr9uo7v08="
      [
        psutil
        rich
        rich-click
        esp-pylib
        pyparsing
        ruamel-yaml
        requests
        requests-file
        requests-toolbelt
        jsonref
        pydantic
        pydantic-core
        pydantic-settings
        pathvalidate
        truststore
      ];

  esp-coredump = wheel "esp-coredump" "1.18.1" "sha256-qKCioP6syJ9JXl7gqVuReACHGb3/htnbJ8gY7QyG3TM=" [
    construct
    pygdbmi
    esptool
    esp-pylib
    click
    rich-click
    rich
  ];

  esptool = buildPythonPackage rec {
    pname = "esptool";
    version = "5.7.0";
    pyproject = true;

    build-system = [
      setuptools
    ];

    src = fetchPypi {
      inherit pname version;
      hash = "sha256-zF5mv6fg4BrIFMEmGKv1bi15PZKCeCD2V1XGwSgDTaU=";
    };

    doCheck = false;

    dependencies = [
      cryptography
      pyserial
      reedsolo
      pyyaml
      intelhex
      rich-click
      click
      esp-pylib
      ecdsa
    ];

    meta = {
      homepage = "https://github.com/espressif/esptool";
    };
  };

  esp-idf-kconfig = wheel "esp-idf-kconfig" "3.15.0" "sha256-Nje29Vhhz6ZmRpbK8XlF7b/cXaHYqog51J/Tqib6bA0=" [
    esp-pylib
    pyparsing
    textual
  ];

  esp-idf-monitor = wheel "esp-idf-monitor" "1.11.0" "sha256-EZhA1cUVwd6MSxPEBZWu8O6Hln2kQbFcZaeiJMcKmj0=" [
    pyserial
    esp-coredump
    esp-idf-panic-decoder
    pyelftools
    esp-pylib
    rich
    rich-click
  ];

  esp-idf-size = wheel "esp-idf-size" "2.4.0" "sha256-0IewaJEr02Vnk1AcmNv8qHZGXJcNd4JVCbea/uPp08M=" [
    pyyaml
    rich
    rich-click
    esp-pylib
  ];

  esp-idf-nvs-partition-gen =
    wheel "esp-idf-nvs-partition-gen" "0.4.0" "sha256-RNfIIDE4TJTNJZd5fAZjh/XFWLp7adj2WRPGXeaC+So="
      [
        cryptography
        esp-pylib
      ];

  esp-idf-panic-decoder =
    wheel "esp-idf-panic-decoder" "1.5.0" "sha256-xxGrr7me/cND4ZxFtkFrFKhj++KRFfr6gmTO+quFuOo="
      [
        pyelftools
        pyparsing
      ];

  esp-idf-sbom = wheel "esp-idf-sbom" "1.5.0" "sha256-Gwq3LWEM/WSeicpgE5seWUZGiMRUv/nSmgP3esCGxv8=" [
    pyyaml
    schema
    license-expression
    rich
    pyparsing
    esp-pylib
  ];

  pyclang = wheel "pyclang" "0.7.0" "sha256-oZ0zOrAqsN9Ibin6v5YbjjdI2LU0PYFwdk5J8RS7g5M=" [
    esp-pylib
    rich
  ];

  idf-drivers-gdb = wheel "idf-drivers-gdb" "0.1.1" "sha256-qrP7xXv870QzK5UQxLwW7+QNS12x9p9zauOXaQ9T8nM=" [ ];

  freertos_gdb = buildPythonPackage rec {
    pname = "freertos-gdb";
    version = "1.0.4";
    pyproject = true;

    build-system = [
      setuptools
    ];

    src = fetchPypi {
      inherit pname version;
      sha256 = "sha256-lH/dlTX2PuZ89rX5zzpedHkqHvdVy+h6BzJ8rVFmkb8=";
    };

    doCheck = false;

    meta = {
      homepage = "https://github.com/espressif/freertos-gdb";
    };
  };

  esp-idf-diag = buildPythonPackage {
    pname = "esp-idf-diag";
    version = "0.2.0";
    pyproject = true;

    src = fetchurl {
      url = "https://github.com/espressif/esp-idf-diag/archive/refs/tags/v0.2.0.tar.gz";
      sha256 = "sha256-YEwLBYOveUl1xmZeZScXzY98PLCEWGgomt3t1WjJPJQ=";
    };

    build-system = [
      setuptools
    ];

    doCheck = false;

    propagatedBuildInputs = [
      pyyaml
      click
      rich
    ];

    meta = {
      homepage = "https://github.com/espressif/esp-idf-diag";
      description = "Diagnostic tool for ESP-IDF";
    };
  };
}
