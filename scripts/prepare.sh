#!/bin/bash
# The source of pokedaisy-nx2, put together from its originals: PokeDaisy with this repository's patch over it, and Azahar with
# Kaizhar's port merged in. Needs git and a few GB. Building it afterwards: switch2/README.md in the PokeDaisy folder.
#   scripts/prepare.sh [folder]      (default: work)
set -euo pipefail
here=$(cd "$(dirname "$0")/.." && pwd)
out=${1:-$here/work}
mkdir -p "$out"; out=$(cd "$out" && pwd)
[ ! -e "$out/pokedaisy" ] && [ ! -e "$out/azahar-kaizhar" ] || { echo "$out already has a pokedaisy or azahar-kaizhar folder"; exit 1; }
g() { git -c core.autocrlf=false -c core.longpaths=true -c advice.detachedHead=false "$@"; }

echo "== PokeDaisy 1.7.3-beta.4"
g clone -q --depth 1 --branch v1.7.3-beta.4 https://gitlab.com/pokedaisy/pokedaisy.git "$out/pokedaisy"
cd "$out/pokedaisy"
[ "$(git rev-parse HEAD)" = 84ab9c6739004a6c4802ffefefc8bd67797eaf21 ] || { echo "the tag is not the commit this patch was made for"; exit 1; }
git config core.autocrlf false; git config core.longpaths true
g submodule update -q --init --recursive --depth 1 \
  third_party/mgba third_party/zlib third_party/melonds third_party/armgba third_party/dsperate-lr third_party/azahar
git apply --whitespace=nowarn "$here/patches/pokedaisy-switch2.patch"

echo "== Azahar, with Kaizhar merged in"
mkdir "$out/azahar-kaizhar"; cd "$out/azahar-kaizhar"
git init -q; git config core.autocrlf false; git config core.longpaths true
git remote add origin https://github.com/azahar-emu/azahar.git
g fetch -q --depth 1 origin 219d743a1e698101fe1ab8bef43e6563126c3c27; g checkout -q FETCH_HEAD
g submodule update -q --init --recursive --depth 1
git apply --whitespace=nowarn "$out/pokedaisy/third_party/patches/azahar-kaizhar-switch2.patch"
over() { git -C "externals/$1" apply --whitespace=nowarn "$PWD/hen/patches/$2.patch"; }
over cryptopp cryptopp
over dynarmic dynarmic
over oaknut oaknut
over dynarmic/externals/oaknut oaknut
over dynarmic/externals/mcl mcl
echo "ready: $out/pokedaisy and $out/azahar-kaizhar. Next: $out/pokedaisy/switch2/README.md (Building)"
